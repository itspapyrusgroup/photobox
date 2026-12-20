#include "canon_edsdk_camera.h"

#include <windows.h>

#include <chrono>
#include <iomanip>
#include <sstream>
#include <utility>

namespace {

std::string SdkError(EdsError error) {
  std::ostringstream message;
  message << "Canon EDSDK error 0x" << std::hex << std::uppercase << error;
  return message.str();
}

bool ReadMemoryStream(EdsStreamRef stream,
                      std::vector<uint8_t>* bytes,
                      std::string* error) {
  EdsUInt64 length = 0;
  EdsVoid* pointer = nullptr;
  EdsError result = EdsGetLength(stream, &length);
  if (result == EDS_ERR_OK) result = EdsGetPointer(stream, &pointer);
  if (result != EDS_ERR_OK || pointer == nullptr || length == 0) {
    *error = result == EDS_ERR_OK ? "Canon returned an empty image."
                                  : SdkError(result);
    return false;
  }
  const auto* start = static_cast<const uint8_t*>(pointer);
  bytes->assign(start, start + static_cast<size_t>(length));
  return true;
}

}  // namespace

CanonEdsdkCamera::CanonEdsdkCamera(flutter::BinaryMessenger* messenger) {
  worker_ = std::thread([this] { WorkerLoop(); });
  channel_ = std::make_unique<flutter::MethodChannel<Value>>(
      messenger, "papyrusphotobox/windows_edsdk_camera",
      &flutter::StandardMethodCodec::GetInstance());
  channel_->SetMethodCallHandler(
      [this](const flutter::MethodCall<Value>& call,
             std::unique_ptr<Result> result) {
        const std::string method = call.method_name();
        auto shared_result = std::shared_ptr<Result>(std::move(result));
        Enqueue([this, method, shared_result] {
          HandleMethod(method, shared_result);
        });
      });
}

CanonEdsdkCamera::~CanonEdsdkCamera() {
  channel_.reset();
  {
    std::lock_guard<std::mutex> lock(task_mutex_);
    stopping_ = true;
  }
  task_ready_.notify_one();
  if (worker_.joinable()) worker_.join();
}

void CanonEdsdkCamera::Enqueue(Task task) {
  {
    std::lock_guard<std::mutex> lock(task_mutex_);
    if (stopping_) return;
    tasks_.push_back(std::move(task));
  }
  task_ready_.notify_one();
}

void CanonEdsdkCamera::WorkerLoop() {
  // Canon EDSDK requires COM to be initialized as an STA on any thread that
  // accesses the camera. MTA initialization can leave EdsGetCameraList empty.
  CoInitializeEx(nullptr, COINIT_APARTMENTTHREADED);
  while (true) {
    Task task;
    {
      std::unique_lock<std::mutex> lock(task_mutex_);
      task_ready_.wait(lock,
                       [this] { return stopping_ || !tasks_.empty(); });
      if (tasks_.empty() && stopping_) break;
      task = std::move(tasks_.front());
      tasks_.erase(tasks_.begin());
    }
    task();
  }
  Disconnect();
  CoUninitialize();
}

void CanonEdsdkCamera::HandleMethod(const std::string& method,
                                    std::shared_ptr<Result> result) {
  if (method == "connect") {
    std::string error;
    if (!Connect(&error)) {
      result->Error("CANON_EDSDK_CONNECT", error);
      return;
    }
    flutter::EncodableMap response;
    response[Value("connected")] = Value(true);
    response[Value("model")] = Value(camera_model_);
    result->Success(Value(std::move(response)));
    return;
  }

  if (method == "capturePreview") {
    std::vector<uint8_t> bytes;
    std::string error;
    if (!CapturePreview(&bytes, &error)) {
      result->Error("CANON_EDSDK_PREVIEW", error);
      return;
    }
    result->Success(Value(std::move(bytes)));
    return;
  }

  if (method == "captureImage") {
    std::vector<uint8_t> bytes;
    std::string filename;
    std::string error;
    if (!CaptureImage(&bytes, &filename, &error)) {
      result->Error("CANON_EDSDK_CAPTURE", error);
      return;
    }
    flutter::EncodableMap response;
    response[Value("bytes")] = Value(std::move(bytes));
    response[Value("filename")] = Value(filename);
    result->Success(Value(std::move(response)));
    return;
  }

  if (method == "disconnect") {
    Disconnect();
    result->Success();
    return;
  }

  result->NotImplemented();
}

bool CanonEdsdkCamera::Connect(std::string* error) {
  if (camera_ != nullptr) return true;

  EdsError result = EdsInitializeSDK();
  if (result != EDS_ERR_OK) {
    *error = SdkError(result);
    return false;
  }
  sdk_initialized_ = true;

  EdsCameraListRef cameras = nullptr;
  result = EdsGetCameraList(&cameras);
  EdsUInt32 count = 0;
  if (result == EDS_ERR_OK) result = EdsGetChildCount(cameras, &count);
  if (result != EDS_ERR_OK || count == 0) {
    if (cameras != nullptr) EdsRelease(cameras);
    *error = result == EDS_ERR_OK ? "No Canon camera is connected."
                                  : SdkError(result);
    Disconnect();
    return false;
  }

  result = EdsGetChildAtIndex(cameras, 0,
                              reinterpret_cast<EdsBaseRef*>(&camera_));
  EdsRelease(cameras);
  if (result != EDS_ERR_OK || camera_ == nullptr) {
    *error = SdkError(result);
    Disconnect();
    return false;
  }

  EdsDeviceInfo device_info{};
  result = EdsGetDeviceInfo(camera_, &device_info);
  if (result == EDS_ERR_OK) result = EdsOpenSession(camera_);
  if (result != EDS_ERR_OK) {
    *error = SdkError(result);
    Disconnect();
    return false;
  }
  camera_model_ = device_info.szDeviceDescription;

  result = EdsSetObjectEventHandler(camera_, kEdsObjectEvent_All,
                                    HandleObjectEvent, this);
  EdsUInt32 save_to = kEdsSaveTo_Host;
  if (result == EDS_ERR_OK) {
    result = EdsSetPropertyData(camera_, kEdsPropID_SaveTo, 0,
                                sizeof(save_to), &save_to);
  }
  if (result == EDS_ERR_OK) {
    const EdsCapacity capacity{0x7FFFFFFF, 0x1000, 1};
    result = EdsSetCapacity(camera_, capacity);
  }
  if (result == EDS_ERR_OK) {
    EdsUInt32 evf_mode = 1;
    result = EdsSetPropertyData(camera_, kEdsPropID_Evf_Mode, 0,
                                sizeof(evf_mode), &evf_mode);
  }
  if (result == EDS_ERR_OK) {
    EdsUInt32 output_device = 0;
    if (EdsGetPropertyData(camera_, kEdsPropID_Evf_OutputDevice, 0,
                           sizeof(output_device), &output_device) !=
        EDS_ERR_OK) {
      output_device = 0;
    }
    output_device |= kEdsEvfOutputDevice_PC;
    result = EdsSetPropertyData(camera_, kEdsPropID_Evf_OutputDevice, 0,
                                sizeof(output_device), &output_device);
  }
  if (result != EDS_ERR_OK) {
    *error = SdkError(result);
    Disconnect();
    return false;
  }
  return true;
}

void CanonEdsdkCamera::Disconnect() {
  if (camera_ != nullptr) {
    EdsUInt32 output_device = 0;
    if (EdsGetPropertyData(camera_, kEdsPropID_Evf_OutputDevice, 0,
                           sizeof(output_device), &output_device) ==
        EDS_ERR_OK) {
      output_device &= ~kEdsEvfOutputDevice_PC;
      EdsSetPropertyData(camera_, kEdsPropID_Evf_OutputDevice, 0,
                         sizeof(output_device), &output_device);
    }
    EdsUInt32 evf_mode = 0;
    EdsSetPropertyData(camera_, kEdsPropID_Evf_Mode, 0, sizeof(evf_mode),
                       &evf_mode);
    EdsCloseSession(camera_);
    EdsRelease(camera_);
    camera_ = nullptr;
  }
  camera_model_.clear();
  if (sdk_initialized_) {
    EdsTerminateSDK();
    sdk_initialized_ = false;
  }
}

bool CanonEdsdkCamera::CapturePreview(std::vector<uint8_t>* bytes,
                                      std::string* error) {
  if (!Connect(error)) return false;

  EdsStreamRef stream = nullptr;
  EdsEvfImageRef evf_image = nullptr;
  EdsError result = EdsCreateMemoryStream(2 * 1024 * 1024, &stream);
  if (result == EDS_ERR_OK) {
    result = EdsCreateEvfImageRef(stream, &evf_image);
  }
  if (result == EDS_ERR_OK) {
    result = EdsDownloadEvfImage(camera_, evf_image);
  }
  const bool copied = result == EDS_ERR_OK &&
                      ReadMemoryStream(stream, bytes, error);
  if (result != EDS_ERR_OK) *error = SdkError(result);
  if (evf_image != nullptr) EdsRelease(evf_image);
  if (stream != nullptr) EdsRelease(stream);
  EdsGetEvent();
  return copied;
}

bool CanonEdsdkCamera::CaptureImage(std::vector<uint8_t>* bytes,
                                    std::string* filename,
                                    std::string* error) {
  if (!Connect(error)) return false;

  waiting_for_capture_ = true;
  capture_received_ = false;
  captured_bytes_.clear();
  captured_filename_.clear();
  capture_error_.clear();

  EdsError result = EdsSendCommand(camera_, kEdsCameraCommand_TakePicture, 0);
  if (result != EDS_ERR_OK) {
    waiting_for_capture_ = false;
    *error = SdkError(result);
    return false;
  }

  const auto deadline = std::chrono::steady_clock::now() +
                        std::chrono::seconds(30);
  while (!capture_received_ && capture_error_.empty() &&
         std::chrono::steady_clock::now() < deadline) {
    EdsGetEvent();
    Sleep(5);
  }
  waiting_for_capture_ = false;

  if (!capture_error_.empty()) {
    *error = capture_error_;
    return false;
  }
  if (!capture_received_) {
    *error = "Timed out waiting for the Canon capture file.";
    return false;
  }
  *bytes = std::move(captured_bytes_);
  *filename = std::move(captured_filename_);
  return true;
}

EdsError EDSCALLBACK CanonEdsdkCamera::HandleObjectEvent(
    EdsObjectEvent event,
    EdsBaseRef object,
    EdsVoid* context) {
  auto* self = static_cast<CanonEdsdkCamera*>(context);
  if (object == nullptr) return EDS_ERR_OK;

  EdsError result = EDS_ERR_OK;
  if ((event == kEdsObjectEvent_DirItemRequestTransfer ||
       event == kEdsObjectEvent_DirItemRequestTransferDT) &&
      self->waiting_for_capture_ && !self->capture_received_) {
    result = self->DownloadCapturedImage(
        static_cast<EdsDirectoryItemRef>(object));
  }
  EdsRelease(object);
  return result;
}

EdsError CanonEdsdkCamera::DownloadCapturedImage(EdsDirectoryItemRef item) {
  EdsDirectoryItemInfo info{};
  EdsError result = EdsGetDirectoryItemInfo(item, &info);
  EdsStreamRef stream = nullptr;
  if (result == EDS_ERR_OK) {
    result = EdsCreateMemoryStream(info.size, &stream);
  }
  if (result == EDS_ERR_OK) result = EdsDownload(item, info.size, stream);
  if (result == EDS_ERR_OK) result = EdsDownloadComplete(item);

  std::string error;
  std::vector<uint8_t> bytes;
  if (result == EDS_ERR_OK && !ReadMemoryStream(stream, &bytes, &error)) {
    result = EDS_ERR_INTERNAL_ERROR;
  }
  if (stream != nullptr) EdsRelease(stream);

  if (result == EDS_ERR_OK) {
    captured_bytes_ = std::move(bytes);
    captured_filename_ = info.szFileName;
    capture_received_ = true;
  } else {
    capture_error_ = error.empty() ? SdkError(result) : error;
  }
  return result;
}
