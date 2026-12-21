#ifdef _WIN32
#include <winsock2.h>
#include <ws2tcpip.h>
#include <objbase.h>
#else
#include <arpa/inet.h>
#include <netinet/in.h>
#include <sys/socket.h>
#include <unistd.h>
#endif

#include <algorithm>
#include <chrono>
#include <cctype>
#include <cstdint>
#include <cstring>
#include <cstdlib>
#include <filesystem>
#include <fstream>
#include <iterator>
#include <iostream>
#include <map>
#include <mutex>
#include <sstream>
#include <string>
#include <thread>
#include <vector>

#if defined(__linux__)
using WCHAR = wchar_t;
#endif
#include "EDSDK.h"
#ifdef _WIN32
#include "Maid3.h"
#include "Maid3d1.h"
#endif

namespace {
#ifdef _WIN32
using Socket = SOCKET;
void close_socket(Socket socket) { closesocket(socket); }
#else
using Socket = int;
void close_socket(Socket socket) { close(socket); }
#endif

EdsCameraRef camera = nullptr;
bool sdk_started = false;
bool session_open = false;
std::vector<uint8_t> captured;
bool capture_done = false;
EdsError capture_error = EDS_ERR_OK;

#ifdef _WIN32
using NikonInitialize = LPMAIDInitializeSDKProc;
using NikonFree = LPMAIDFreeSDKProc;
using NikonConnect = LPMAIDConnectDeviceProc;
using NikonDisconnect = LPMAIDDisconnectDeviceProc;
using NikonShoot = LPMAIDStartShooting;
using NikonLiveStart = LPMAIDStartLiveView;
using NikonLiveStop = LPMAIDStopLiveView;
using NikonLiveStatus = LPMAIDGetLiveViewStatus;
using NikonDevices = LPMAIDEnumDevices;
HMODULE nikon_module = nullptr;
NikonInitialize nikon_initialize = nullptr;
NikonFree nikon_free = nullptr;
NikonConnect nikon_connect = nullptr;
NikonDisconnect nikon_disconnect = nullptr;
NikonShoot nikon_shoot = nullptr;
NikonLiveStart nikon_live_start = nullptr;
NikonLiveStop nikon_live_stop = nullptr;
NikonLiveStatus nikon_live_status = nullptr;
NikonDevices nikon_enum_devices = nullptr;
LPNkMAIDEnumDevices nikon_device_list = nullptr;
bool nikon_initialized = false;
bool nikon_connected = false;
bool nikon_live = false;
bool nikon_backend = false;
std::string nikon_model;
std::vector<uint8_t> nikon_preview;
std::mutex nikon_mutex;
std::filesystem::path nikon_capture_directory;

void* CALLPASCAL CALLBACK nikon_alloc(size_t size) { return std::malloc(size); }
void CALLPASCAL CALLBACK nikon_free_memory(void* memory) { std::free(memory); }
NKERROR CALLPASCAL CALLBACK nikon_live_data(NKREF, LPNkMAIDLiveViewData data) {
  if (data == nullptr || data->pImageData == nullptr || data->ulLvImageSize == 0) return kNkMAIDResult_NoError;
  std::lock_guard<std::mutex> lock(nikon_mutex);
  const auto* begin = static_cast<const uint8_t*>(data->pImageData);
  nikon_preview.assign(begin, begin + data->ulLvImageSize);
  return kNkMAIDResult_NoError;
}

bool initialize_nikon(std::string* error) {
  if (nikon_connected) { nikon_backend = true; return true; }
  if (const wchar_t* local_app_data = _wgetenv(L"LOCALAPPDATA")) {
    const auto source = std::filesystem::current_path() / L"Nikon";
    const auto destination = std::filesystem::path(local_app_data) / L"Nikon" / L"NXTether";
    std::error_code fs_error;
    std::filesystem::create_directories(destination, fs_error);
    for (const wchar_t* name : {L"DC_PTP_Config.config", L"MaidLayer.config", L"RangeValue.config"}) {
      std::filesystem::copy_file(source / name, destination / name,
          std::filesystem::copy_options::overwrite_existing, fs_error);
      fs_error.clear();
    }
  }
  if (nikon_module == nullptr) {
    nikon_module = LoadLibraryW(L"ControlServiceLayer.dll");
    if (nikon_module == nullptr) { *error = "Nikon MAID3 runtime is unavailable."; return false; }
#define NIKON_LOAD(field, type, name) field = reinterpret_cast<type>(GetProcAddress(nikon_module, name)); if (field == nullptr) { *error = std::string("Nikon SDK is missing ") + name; return false; }
    NIKON_LOAD(nikon_initialize, NikonInitialize, "InitializeSDK")
    NIKON_LOAD(nikon_free, NikonFree, "FreeSDK")
    NIKON_LOAD(nikon_connect, NikonConnect, "ConnectDevice")
    NIKON_LOAD(nikon_disconnect, NikonDisconnect, "DisconnectDevice")
    NIKON_LOAD(nikon_shoot, NikonShoot, "StartShooting")
    NIKON_LOAD(nikon_live_start, NikonLiveStart, "StartLiveView")
    NIKON_LOAD(nikon_live_stop, NikonLiveStop, "StopLiveView")
    NIKON_LOAD(nikon_live_status, NikonLiveStatus, "GetLiveViewStatus")
    NIKON_LOAD(nikon_enum_devices, NikonDevices, "EnumDevices")
#undef NIKON_LOAD
  }
  if (!nikon_initialized) {
    NkMAIDCSCallback callback{};
    callback.pLiveViewDataProc = reinterpret_cast<LPNKFUNC>(nikon_live_data);
    LPNkMAIDEnumCapInfo caps = nullptr;
    const NKERROR init = nikon_initialize(nikon_alloc, nikon_free_memory, &callback, &nikon_device_list, &caps);
    if (init != kNkMAIDResult_NoError) { *error = "Nikon MAID3 could not initialize (" + std::to_string(init) + ")."; return false; }
    nikon_initialized = true;
  }
  if (nikon_device_list == nullptr) {
    *error = "Nikon camera was not found by MAID3.";
    return false;
  }
  ULONG selected = 0;
  for (ULONG i = 0; i < nikon_device_list->ulElements; ++i) if (nikon_device_list->pDeviceData[i].Availability) { selected = i; break; }
  if (nikon_device_list->ulElements == 0 || !nikon_device_list->pDeviceData[selected].Availability) { *error = "No available Nikon camera is connected."; return false; }
  LPNkMAIDEnumCapInfo caps = nullptr;
  const NkMAIDDeviceInfo info = nikon_device_list->pDeviceData[selected];
  const NKERROR connected = nikon_connect(info.ID, &caps);
  if (connected != kNkMAIDResult_NoError) { *error = "Nikon MAID3 could not connect (" + std::to_string(connected) + ")."; return false; }
  nikon_connected = true;
  nikon_backend = true;
  nikon_model = info.Name;
  const auto root = std::filesystem::temp_directory_path() / L"papyrus-nikon-captures";
  std::error_code fs_error;
  std::filesystem::create_directories(root, fs_error);
  nikon_capture_directory = root;
  *error = nikon_model;
  return true;
}

bool nikon_preview_image(std::vector<uint8_t>* bytes, std::string* error) {
  if (!nikon_live) {
    const NKERROR result = nikon_live_start(nullptr, nullptr);
    if (result != kNkMAIDResult_NoError) { *error = "Nikon live view could not start (" + std::to_string(result) + ")."; return false; }
    nikon_live = true;
  }
  for (int attempt = 0; attempt < 20; ++attempt) {
    { std::lock_guard<std::mutex> lock(nikon_mutex); if (!nikon_preview.empty()) { *bytes = nikon_preview; return true; } }
    std::this_thread::sleep_for(std::chrono::milliseconds(100));
  }
  *error = "Nikon live view did not return an image.";
  return false;
}

bool nikon_capture_image(std::vector<uint8_t>* bytes, std::string* error) {
  const auto before = std::filesystem::file_time_type::clock::now();
  MAIDShootingStructure shooting{};
  shooting.ShootingType = kNkSDKShootingTypeSingle;
  shooting.bAutoFocus = true;
  const auto destination = nikon_capture_directory.wstring();
  wcsncpy_s(shooting.ImageSavePath, destination.c_str(), _TRUNCATE);
  const NKERROR result = nikon_shoot(shooting, nullptr, nullptr);
  if (result != kNkMAIDResult_NoError) { *error = "Nikon capture failed (" + std::to_string(result) + ")."; return false; }
  const auto deadline = std::chrono::steady_clock::now() + std::chrono::seconds(40);
  std::filesystem::path newest;
  while (std::chrono::steady_clock::now() < deadline) {
    std::error_code fs_error;
    for (const auto& item : std::filesystem::directory_iterator(nikon_capture_directory, fs_error)) {
      if (!item.is_regular_file() || item.last_write_time() < before) continue;
      const auto extension = item.path().extension().wstring();
      if (_wcsicmp(extension.c_str(), L".jpg") && _wcsicmp(extension.c_str(), L".jpeg")) continue;
      if (newest.empty() || item.last_write_time() > std::filesystem::last_write_time(newest)) newest = item.path();
    }
    if (!newest.empty() && std::filesystem::file_size(newest, fs_error) > 0) {
      std::ifstream file(newest, std::ios::binary);
      bytes->assign(std::istreambuf_iterator<char>(file), {});
      if (!bytes->empty()) return true;
    }
    std::this_thread::sleep_for(std::chrono::milliseconds(200));
  }
  *error = "Nikon capture did not produce a JPEG file. Select JPEG image quality on the camera.";
  return false;
}
#endif

std::string error_text(EdsError error) {
  return "Canon EDSDK error 0x" + std::to_string(error);
}

bool read_stream(EdsStreamRef stream, std::vector<uint8_t>* bytes) {
  EdsUInt64 size = 0;
  EdsVoid* pointer = nullptr;
  if (EdsGetLength(stream, &size) != EDS_ERR_OK || size == 0 ||
      EdsGetPointer(stream, &pointer) != EDS_ERR_OK || pointer == nullptr) {
    return false;
  }
  const auto* begin = static_cast<const uint8_t*>(pointer);
  bytes->assign(begin, begin + static_cast<size_t>(size));
  return true;
}

EdsError EDSCALLBACK on_object(EdsObjectEvent event, EdsBaseRef object,
                               EdsVoid*) {
  if (object == nullptr) return EDS_ERR_OK;
  EdsError result = EDS_ERR_OK;
  if (event == kEdsObjectEvent_DirItemRequestTransfer ||
      event == kEdsObjectEvent_DirItemRequestTransferDT) {
    auto item = static_cast<EdsDirectoryItemRef>(object);
    EdsDirectoryItemInfo info{};
    result = EdsGetDirectoryItemInfo(item, &info);
    EdsStreamRef stream = nullptr;
    if (result == EDS_ERR_OK) result = EdsCreateMemoryStream(info.size, &stream);
    if (result == EDS_ERR_OK) result = EdsDownload(item, info.size, stream);
    if (result == EDS_ERR_OK) result = EdsDownloadComplete(item);
    if (result == EDS_ERR_OK && !read_stream(stream, &captured)) {
      result = EDS_ERR_INTERNAL_ERROR;
    }
    if (stream != nullptr) EdsRelease(stream);
    capture_error = result;
    capture_done = true;
  }
  EdsRelease(object);
  return result;
}

bool connect_camera(std::string* model, std::string* error) {
#ifdef _WIN32
  if (initialize_nikon(error)) { *model = nikon_model; return true; }
  // Keep the existing Canon path available when a Nikon camera is absent.
  error->clear();
#endif
  if (camera != nullptr) return true;
  EdsError result = EdsInitializeSDK();
  if (result != EDS_ERR_OK) { *error = error_text(result); return false; }
  sdk_started = true;
  EdsCameraListRef list = nullptr;
  EdsUInt32 count = 0;
  result = EdsGetCameraList(&list);
  if (result != EDS_ERR_OK) {
    if (list) EdsRelease(list);
    *error = error_text(result);
    EdsTerminateSDK();
    sdk_started = false;
    return false;
  }
  result = EdsGetChildCount(list, &count);
  if (result != EDS_ERR_OK || count == 0) {
    if (list) EdsRelease(list);
    *error = result == EDS_ERR_OK
        ? "No Canon camera is connected."
        : error_text(result);
    EdsTerminateSDK();
    sdk_started = false;
    return false;
  }
  result = EdsGetChildAtIndex(list, 0, reinterpret_cast<EdsBaseRef*>(&camera));
  EdsRelease(list);
  EdsDeviceInfo info{};
  if (result == EDS_ERR_OK) result = EdsGetDeviceInfo(camera, &info);
  if (result == EDS_ERR_OK) {
    result = EdsOpenSession(camera);
    session_open = result == EDS_ERR_OK;
  }
  if (result == EDS_ERR_OK) result = EdsSetObjectEventHandler(
      camera, kEdsObjectEvent_All, on_object, nullptr);
  EdsUInt32 save_to = kEdsSaveTo_Host;
  if (result == EDS_ERR_OK) result = EdsSetPropertyData(
      camera, kEdsPropID_SaveTo, 0, sizeof(save_to), &save_to);
  if (result == EDS_ERR_OK) {
    const EdsCapacity capacity{0x7fffffff, 0x1000, 1};
    result = EdsSetCapacity(camera, capacity);
  }
  EdsUInt32 mode = 1;
  if (result == EDS_ERR_OK) result = EdsSetPropertyData(
      camera, kEdsPropID_Evf_Mode, 0, sizeof(mode), &mode);
  EdsUInt32 output = 0;
  if (result == EDS_ERR_OK) {
    EdsGetPropertyData(camera, kEdsPropID_Evf_OutputDevice, 0,
                       sizeof(output), &output);
    output |= kEdsEvfOutputDevice_PC;
    result = EdsSetPropertyData(camera, kEdsPropID_Evf_OutputDevice, 0,
                                sizeof(output), &output);
  }
  if (result != EDS_ERR_OK) {
    *error = error_text(result);
    if (camera != nullptr) {
      if (session_open) EdsCloseSession(camera);
      EdsRelease(camera);
    }
    session_open = false;
    camera = nullptr;
    EdsTerminateSDK(); sdk_started = false;
    return false;
  }
  *model = info.szDeviceDescription;
  return true;
}

bool preview(std::vector<uint8_t>* bytes, std::string* error) {
#ifdef _WIN32
  if (nikon_backend) return nikon_preview_image(bytes, error);
#endif
  EdsStreamRef stream = nullptr;
  EdsEvfImageRef image = nullptr;
  EdsError result = EdsCreateMemoryStream(2 * 1024 * 1024, &stream);
  if (result == EDS_ERR_OK) result = EdsCreateEvfImageRef(stream, &image);
  if (result == EDS_ERR_OK) result = EdsDownloadEvfImage(camera, image);
  bool ok = result == EDS_ERR_OK && read_stream(stream, bytes);
  if (!ok) *error = result == EDS_ERR_OK ? "Empty liveview frame." : error_text(result);
  if (image) EdsRelease(image);
  if (stream) EdsRelease(stream);
  EdsGetEvent();
  return ok;
}

bool capture(std::vector<uint8_t>* bytes, std::string* error) {
#ifdef _WIN32
  if (nikon_backend) return nikon_capture_image(bytes, error);
#endif
  captured.clear(); capture_done = false; capture_error = EDS_ERR_OK;
  EdsError result = EdsSendCommand(camera, kEdsCameraCommand_TakePicture, 0);
  if (result != EDS_ERR_OK) { *error = error_text(result); return false; }
  const auto deadline = std::chrono::steady_clock::now() + std::chrono::seconds(30);
  while (!capture_done && std::chrono::steady_clock::now() < deadline) {
    EdsGetEvent(); std::this_thread::sleep_for(std::chrono::milliseconds(5));
  }
  if (!capture_done || capture_error != EDS_ERR_OK) {
    *error = capture_done ? error_text(capture_error) : "Capture timed out.";
    return false;
  }
  *bytes = captured; return true;
}

std::string json_escape(const std::string& value) {
  std::string out;
  for (char c : value) { if (c == '"' || c == '\\') out += '\\'; if (c >= 32) out += c; }
  return out;
}

struct SettingProperty {
  EdsPropertyID id;
  const char* name;
  const char* label;
};

const std::vector<SettingProperty>& setting_properties() {
  static const std::vector<SettingProperty> properties = {
      {kEdsPropID_ISOSpeed, "iso", "ISO"},
      {kEdsPropID_Tv, "shutterSpeed", "Shutter Speed"},
      {kEdsPropID_Av, "aperture", "Aperture"},
      {kEdsPropID_ExposureCompensation, "exposureCompensation", "Exposure Compensation"},
      {kEdsPropID_WhiteBalance, "whiteBalance", "White Balance"},
      {kEdsPropID_MeteringMode, "meteringMode", "Metering Mode"},
      {kEdsPropID_ImageQuality, "imageQuality", "Image Quality"},
  };
  return properties;
}

const std::map<EdsUInt32, std::string>& value_labels(EdsPropertyID property) {
  static const std::map<EdsUInt32, std::string> iso = {
      {0x00, "Auto"}, {0x28, "6"}, {0x30, "12"}, {0x38, "25"},
      {0x40, "50"}, {0x48, "100"}, {0x4b, "125"}, {0x4d, "160"},
      {0x50, "200"}, {0x53, "250"}, {0x55, "320"}, {0x58, "400"},
      {0x5b, "500"}, {0x5d, "640"}, {0x60, "800"}, {0x63, "1000"},
      {0x65, "1250"}, {0x68, "1600"}, {0x6b, "2000"}, {0x6d, "2500"},
      {0x70, "3200"}, {0x73, "4000"}, {0x75, "5000"}, {0x78, "6400"},
      {0x7b, "8000"}, {0x7d, "10000"}, {0x80, "12800"}, {0x83, "16000"},
      {0x85, "20000"}, {0x88, "25600"}, {0x8b, "32000"}, {0x8d, "40000"},
      {0x90, "51200"}, {0x93, "64000"}, {0x95, "80000"}, {0x98, "102400"},
      {0xa0, "204800"}, {0xa8, "409600"}, {0xb0, "819200"}};
  static const std::map<EdsUInt32, std::string> tv = {
      {0x04,"Auto"},{0x0c,"Bulb"},{0x10,"30 s"},{0x13,"25 s"},{0x18,"15 s"},
      {0x14,"20 s"},{0x15,"20 s"},{0x1b,"13 s"},{0x1c,"10 s"},{0x1d,"10 s"},
      {0x20,"8 s"},{0x23,"6 s"},{0x24,"6 s"},{0x25,"5 s"},{0x28,"4 s"},
      {0x2b,"3.2 s"},{0x2c,"3 s"},{0x2d,"2.5 s"},{0x30,"2 s"},{0x33,"1.6 s"},
      {0x34,"1.5 s"},{0x35,"1.3 s"},{0x38,"1 s"},{0x3b,"0.8 s"},{0x3c,"0.7 s"},
      {0x3d,"0.6 s"},{0x40,"0.5 s"},{0x43,"0.4 s"},{0x44,"1/3 s"},{0x45,"1/3 s"},
      {0x48,"1/4 s"},{0x4b,"1/5 s"},{0x4c,"1/6 s"},{0x4d,"1/6 s"},{0x50,"1/8 s"},
      {0x53,"1/10 s"},{0x54,"1/10 s"},{0x55,"1/13 s"},{0x58,"1/15 s"},{0x5b,"1/20 s"},
      {0x5c,"1/20 s"},{0x5d,"1/25 s"},{0x60,"1/30 s"},{0x63,"1/40 s"},{0x64,"1/45 s"},
      {0x65,"1/50 s"},{0x68,"1/60 s"},{0x6b,"1/80 s"},{0x6c,"1/90 s"},{0x6d,"1/100 s"},
      {0x70,"1/125 s"},{0x73,"1/160 s"},{0x74,"1/180 s"},{0x75,"1/200 s"},
      {0x78,"1/250 s"},{0x7b,"1/320 s"},{0x7c,"1/350 s"},{0x7d,"1/400 s"},
      {0x80,"1/500 s"},{0x83,"1/640 s"},{0x84,"1/750 s"},{0x85,"1/800 s"},
      {0x88,"1/1000 s"},{0x8b,"1/1250 s"},{0x8c,"1/1500 s"},{0x8d,"1/1600 s"},
      {0x90,"1/2000 s"},{0x93,"1/2500 s"},{0x94,"1/3000 s"},{0x95,"1/3200 s"},
      {0x98,"1/4000 s"},{0x9b,"1/5000 s"},{0x9c,"1/6000 s"},{0x9d,"1/6400 s"},
      {0xa0,"1/8000 s"},{0xa3,"1/10000 s"},{0xa4,"1/12000 s"},{0xa5,"1/12800 s"},
      {0xa8,"1/16000 s"},{0xab,"1/20000 s"},{0xac,"1/24000 s"},{0xad,"1/25600 s"},
      {0xb0,"1/32000 s"},{0xb3,"1/40000 s"},{0xb4,"1/48000 s"},{0xb5,"1/51200 s"},{0xb8,"1/64000 s"}};
  static const std::map<EdsUInt32, std::string> av = {
      {0x08,"1.0"},{0x0b,"1.1"},{0x0c,"1.2"},{0x0d,"1.2"},{0x10,"1.4"},
      {0x13,"1.6"},{0x14,"1.8"},{0x15,"1.8"},{0x18,"2.0"},{0x1b,"2.2"},
      {0x1c,"2.5"},{0x1d,"2.5"},{0x20,"2.8"},{0x23,"3.2"},{0x80,"3.3"},
      {0x85,"3.4"},{0x24,"3.5"},{0x25,"3.5"},{0x28,"4.0"},{0x2b,"4.5"},
      {0x2c,"4.5"},{0x2d,"5.0"},{0x30,"5.6"},{0x33,"6.3"},{0x34,"6.7"},
      {0x35,"7.1"},{0x38,"8.0"},{0x3b,"9.0"},{0x3c,"9.5"},{0x3d,"10"},
      {0x40,"11"},{0x43,"13"},{0x44,"13"},{0x45,"14"},{0x48,"16"},
      {0x4b,"18"},{0x4c,"19"},{0x4d,"20"},{0x50,"22"},{0x53,"25"},
      {0x54,"27"},{0x55,"29"},{0x58,"32"},{0x5b,"36"},{0x5c,"38"},
      {0x5d,"40"},{0x60,"45"},{0x63,"51"},{0x64,"54"},{0x65,"57"},
      {0x68,"64"},{0x6b,"72"},{0x6c,"76"},{0x6d,"80"},{0x70,"91"},{0xff,"Auto"}};
  static const std::map<EdsUInt32, std::string> compensation = {
      {0xd8,"-5"},{0xe0,"-4"},{0xe8,"-3"},{0xf0,"-2"},{0xf8,"-1"},
      {0xfb,"-2/3"},{0xfc,"-1/2"},{0xfd,"-1/3"},{0,"0"},
      {3,"+1/3"},{4,"+1/2"},{5,"+2/3"},{8,"+1"},{0x10,"+2"},
      {0x18,"+3"},{0x20,"+4"},{0x28,"+5"}};
  static const std::map<EdsUInt32, std::string> white_balance = {
      {0,"Auto: Ambience priority"},{1,"Daylight"},{2,"Cloudy"},{3,"Tungsten light"},
      {4,"White fluorescent light"},{5,"Flash"},{6,"Custom1"},{8,"Shade"},
      {9,"Color temp."},{10,"Custom white balance PC-1"},{11,"Custom white balance PC-2"},
      {12,"Custom white balance PC-3"},{15,"Custom2"},{16,"Custom3"},{17,"Underwater"},
      {18,"Custom4"},{19,"Custom5"},{20,"Custom white balance PC-4"},
      {21,"Custom white balance PC-5"},{23,"Auto: White priority"},
      {24,"Color temp. 2"},{25,"Color temp. 3"},{26,"Color temp. 4"}};
  static const std::map<EdsUInt32, std::string> metering = {
      {0,"Spot"},{1,"Evaluative"},{2,"Partial"},{3,"Center-weighted average"}};
  static const std::map<EdsUInt32, std::string> drive = {
      {0,"Single"},{1,"Continuous (Medium)"},{4,"Continuous (High)"},
      {5,"Continuous (Low)"},{7,"Self-timer (Continuous)"},
      {0x10,"Self-timer (10 sec)"},{0x11,"Self-timer (2 sec)"}};
  static const std::map<EdsUInt32, std::string> af = {
      {0,"One-Shot AF"},{1,"AI Servo AF"},{2,"AI Focus AF"}};
  static const std::map<EdsUInt32, std::string> image_quality = {
      {EdsImageQuality_LJ,"Jpeg Large"},{EdsImageQuality_MJ,"Jpeg Middle"},
      {EdsImageQuality_SJ,"Jpeg Small"},{EdsImageQuality_LJF,"Jpeg Large Fine"},
      {EdsImageQuality_LJN,"Jpeg Large Normal"},{EdsImageQuality_MJF,"Jpeg Middle Fine"},
      {EdsImageQuality_MJN,"Jpeg Middle Normal"},{EdsImageQuality_SJF,"Jpeg Small Fine"},
      {EdsImageQuality_SJN,"Jpeg Small Normal"},{EdsImageQuality_LR,"RAW"},
      {EdsImageQuality_LRLJF,"RAW + Jpeg Large Fine"},{EdsImageQuality_LRLJN,"RAW + Jpeg Large Normal"}};
  static const std::map<EdsUInt32, std::string> shooting_mode = {
      {0,"Program (P)"},{1,"Shutter Priority (Tv)"},
      {2,"Aperture Priority (Av)"},{3,"Manual (M)"},
      {4,"Bulb"},{55,"Flexible Priority (Fv)"}};
  switch (property) {
    case kEdsPropID_AEModeSelect: return shooting_mode;
    case kEdsPropID_ISOSpeed: return iso;
    case kEdsPropID_Tv: return tv;
    case kEdsPropID_Av: return av;
    case kEdsPropID_ExposureCompensation: return compensation;
    case kEdsPropID_WhiteBalance: return white_balance;
    case kEdsPropID_MeteringMode: return metering;
    case kEdsPropID_DriveMode: return drive;
    case kEdsPropID_AFMode: return af;
    case kEdsPropID_ImageQuality: return image_quality;
    default: return iso;
  }
}

std::string setting_value_label(EdsPropertyID property, EdsUInt32 value) {
  const auto& labels = value_labels(property);
  const auto found = labels.find(value);
  if (found != labels.end()) return found->second;
  std::ostringstream label;
  label << "0x" << std::hex << std::uppercase << value;
  return label.str();
}

std::string settings_json() {
#ifdef _WIN32
  if (nikon_backend) return "[]";
#endif
  std::ostringstream json;
  json << '[';
  bool first_setting = true;
  for (const auto& property : setting_properties()) {
    EdsPropertyDesc description{};
    EdsUInt32 current = 0;
    if (EdsGetPropertyDesc(camera, property.id, &description) != EDS_ERR_OK ||
        description.numElements <= 0 ||
        EdsGetPropertyData(camera, property.id, 0, sizeof(current), &current) != EDS_ERR_OK) {
      continue;
    }
    std::vector<std::string> choices;
    for (EdsInt32 index = 0; index < description.numElements && index < 128; ++index) {
      choices.push_back(setting_value_label(property.id,
                                            static_cast<EdsUInt32>(description.propDesc[index])));
    }
    if (choices.empty()) continue;
    if (!first_setting) json << ',';
    first_setting = false;
    json << "{\"name\":\"" << property.name << "\",\"label\":\"" << property.label
         << "\",\"value\":\"" << json_escape(setting_value_label(property.id, current))
         << "\",\"choices\":[";
    for (size_t index = 0; index < choices.size(); ++index) {
      if (index) json << ',';
      json << "\"" << json_escape(choices[index]) << "\"";
    }
    json << "],\"isRange\":false,\"rangeMin\":0,\"rangeMax\":0,\"rangeStep\":0,\"rangeValue\":0}";
  }
  json << ']';
  return json.str();
}

std::string request_field(const std::string& request, const std::string& name) {
  const std::string key = "\"" + name + "\"";
  const size_t key_at = request.find(key);
  if (key_at == std::string::npos) return {};
  const size_t colon = request.find(':', key_at + key.size());
  const size_t start = request.find('"', colon + 1);
  const size_t end = request.find('"', start + 1);
  if (colon == std::string::npos || start == std::string::npos || end == std::string::npos) return {};
  return request.substr(start + 1, end - start - 1);
}

EdsError set_camera_setting(const std::string& name, const std::string& label) {
#ifdef _WIN32
  if (nikon_backend) return EDS_ERR_PROPERTIES_MISMATCH;
#endif
  for (const auto& property : setting_properties()) {
    if (name != property.name) continue;
    EdsPropertyDesc description{};
    if (EdsGetPropertyDesc(camera, property.id, &description) != EDS_ERR_OK) return EDS_ERR_PROPERTIES_MISMATCH;
    for (EdsInt32 index = 0; index < description.numElements && index < 128; ++index) {
      const auto value = static_cast<EdsUInt32>(description.propDesc[index]);
      if (setting_value_label(property.id, value) == label) {
        const EdsError result = EdsSetPropertyData(camera, property.id, 0, sizeof(value), &value);
        EdsGetEvent();
        return result;
      }
    }
    return EDS_ERR_PROPERTIES_MISMATCH;
  }
  return EDS_ERR_PROPERTIES_MISMATCH;
}

std::string status_json() {
  std::string model, error;
  bool connected = connect_camera(&model, &error);
  return connected ? "{\"connected\":true,\"model\":\"" + json_escape(model) + "\"}"
                   : "{\"connected\":false,\"error\":\"" + json_escape(error) + "\"}";
}

void send_response(Socket client, int status, const char* type,
                   const std::vector<uint8_t>& body, const std::string& origin) {
  const std::string header = "HTTP/1.1 " + std::to_string(status) +
      (status == 200 ? " OK\r\n" : status == 204 ? " No Content\r\n" : " Service Unavailable\r\n") +
      "Content-Type: " + type + "\r\nContent-Length: " + std::to_string(body.size()) +
      "\r\nConnection: close\r\nAccess-Control-Allow-Origin: " + origin +
      "\r\nAccess-Control-Allow-Methods: GET, POST, OPTIONS\r\nAccess-Control-Allow-Headers: Content-Type\r\nAccess-Control-Expose-Headers: x-camera-filename\r\nVary: Origin\r\n\r\n";
  auto send_all = [client](const char* data, size_t size) {
    size_t sent = 0;
    while (sent < size) {
      const int amount = send(client, data + sent,
                              static_cast<int>(std::min<size_t>(size - sent, 1 << 20)), 0);
      if (amount <= 0) return;
      sent += static_cast<size_t>(amount);
    }
  };
  send_all(header.data(), header.size());
  if (!body.empty()) send_all(reinterpret_cast<const char*>(body.data()), body.size());
}

std::vector<uint8_t> as_bytes(const std::string& text) {
  return std::vector<uint8_t>(text.begin(), text.end());
}

void serve_client(Socket client) {
  std::string request;
  char buffer[4096];
  size_t header_end = std::string::npos;
  size_t expected_size = 0;
  while (true) {
    const int received = recv(client, buffer, sizeof(buffer), 0);
    if (received <= 0) { close_socket(client); return; }
    request.append(buffer, static_cast<size_t>(received));
    header_end = request.find("\r\n\r\n");
    if (header_end != std::string::npos) {
      std::string lower_headers = request.substr(0, header_end);
      std::transform(lower_headers.begin(), lower_headers.end(),
                     lower_headers.begin(), [](unsigned char ch) {
                       return static_cast<char>(std::tolower(ch));
                     });
      const auto length_at = lower_headers.find("content-length:");
      if (length_at != std::string::npos && length_at < header_end) {
        const auto value_at = lower_headers.find_first_of("0123456789", length_at);
        if (value_at != std::string::npos && value_at < header_end) {
          expected_size = static_cast<size_t>(std::stoul(lower_headers.substr(value_at)));
        }
      }
      if (request.size() >= header_end + 4 + expected_size) break;
    }
  }
  const size_t line_end = request.find("\r\n");
  const std::string line = request.substr(0, line_end);
  const size_t origin_pos = request.find("\r\nOrigin: ");
  std::string origin = "null";
  if (origin_pos != std::string::npos) {
    const size_t begin = origin_pos + 10;
    const size_t end = request.find("\r\n", begin);
    origin = request.substr(begin, end - begin);
    if (origin.rfind("http://127.0.0.1:", 0) != 0 && origin.rfind("http://localhost:", 0) != 0 &&
        origin.rfind("https://127.0.0.1:", 0) != 0 && origin.rfind("https://localhost:", 0) != 0) origin = "null";
  }
  if (line.rfind("OPTIONS ", 0) == 0) {
    send_response(client, 204, "text/plain", {}, origin);
  } else if (line.find("/api/camera/status") != std::string::npos) {
    const auto json = status_json();
    send_response(client, 200, "application/json", as_bytes(json), origin);
  } else if (line.find("/api/camera/settings") != std::string::npos &&
             line.rfind("GET ", 0) == 0) {
    std::string model, error;
    if (connect_camera(&model, &error)) {
      const auto json = settings_json();
      send_response(client, 200, "application/json", as_bytes(json), origin);
    } else {
      const std::string body = "{\"error\":\"" + json_escape(error) + "\"}";
      send_response(client, 503, "application/json", as_bytes(body), origin);
    }
  } else if (line.find("POST /api/camera/settings") == 0) {
    std::string model, error;
    const std::string name = request_field(request, "name");
    const std::string value = request_field(request, "value");
    if (connect_camera(&model, &error)) {
      const EdsError result = set_camera_setting(name, value);
      if (result == EDS_ERR_OK) {
        const std::string body = "{\"ok\":true}";
        send_response(client, 200, "application/json", as_bytes(body), origin);
      } else {
        const std::string body = "{\"error\":\"" + json_escape(error_text(result)) + "\"}";
        send_response(client, 503, "application/json", as_bytes(body), origin);
      }
    } else {
      const std::string body = "{\"error\":\"" + json_escape(error) + "\"}";
      send_response(client, 503, "application/json", as_bytes(body), origin);
    }
  } else if (line.find("/api/camera/preview") != std::string::npos) {
    std::vector<uint8_t> bytes; std::string error;
    std::string model;
    if (connect_camera(&model, &error) && preview(&bytes, &error)) send_response(client, 200, "image/jpeg", bytes, origin);
    else { const std::string body = "{\"error\":\"" + json_escape(error) + "\"}"; send_response(client, 503, "application/json", as_bytes(body), origin); }
  } else if (line.find("POST /api/camera/capture") == 0) {
    std::vector<uint8_t> bytes; std::string error, model;
    if (connect_camera(&model, &error) && capture(&bytes, &error)) send_response(client, 200, "image/jpeg", bytes, origin);
    else { const std::string body = "{\"error\":\"" + json_escape(error) + "\"}"; send_response(client, 503, "application/json", as_bytes(body), origin); }
  } else {
    const std::string body = "{\"error\":\"Unknown EDSDK endpoint.\"}";
    send_response(client, 404, "application/json", as_bytes(body), origin);
  }
  close_socket(client);
}
}  // namespace

int main() {
#ifdef _WIN32
  const HRESULT com_result = CoInitializeEx(nullptr, COINIT_APARTMENTTHREADED);
  if (FAILED(com_result)) {
    std::cerr << "Could not initialize the Canon EDSDK COM apartment." << std::endl;
    return 2;
  }
  WSADATA data{};
  if (WSAStartup(MAKEWORD(2, 2), &data) != 0) {
    CoUninitialize();
    return 2;
  }
#endif
  Socket server = socket(AF_INET, SOCK_STREAM, IPPROTO_TCP);
  if (server < 0) return 3;
  int reuse = 1;
  setsockopt(server, SOL_SOCKET, SO_REUSEADDR, reinterpret_cast<const char*>(&reuse), sizeof(reuse));
  sockaddr_in address{};
  address.sin_family = AF_INET; address.sin_port = htons(8083); address.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
  if (bind(server, reinterpret_cast<sockaddr*>(&address), sizeof(address)) < 0) {
    std::cerr << "Could not bind 127.0.0.1:8083. Stop the older EDSDK bridge or free the port."
              << std::endl;
    close_socket(server);
    return 4;
  }
  if (listen(server, 8) < 0) {
    std::cerr << "Could not listen on 127.0.0.1:8083." << std::endl;
    close_socket(server);
    return 4;
  }
  std::cout << "Canon EDSDK service listening on http://127.0.0.1:8083" << std::endl;
  while (true) {
    Socket client = accept(server, nullptr, nullptr);
    // Keep all EDSDK calls on one thread; Canon's event pump is thread-affine.
    if (client >= 0) serve_client(client);
  }
  return 0;
}
