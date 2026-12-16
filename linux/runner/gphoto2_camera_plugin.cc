#include "gphoto2_camera_plugin.h"

#include <gphoto2/gphoto2-abilities-list.h>
#include <gphoto2/gphoto2-camera.h>
#include <gphoto2/gphoto2-context.h>
#include <gphoto2/gphoto2-file.h>
#include <gphoto2/gphoto2-list.h>
#include <gphoto2/gphoto2-port-info-list.h>
#include <gphoto2/gphoto2-result.h>
#include <gphoto2/gphoto2-widget.h>
#include <gst/app/gstappsink.h>
#include <gst/gst.h>

#include <algorithm>
#include <cctype>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <memory>
#include <mutex>
#include <sstream>
#include <string>
#include <thread>
#include <vector>

namespace {

struct CameraSetting {
  std::string name;
  std::string label;
  std::string value;
  std::vector<std::string> choices;
  bool is_range = false;
  float range_min = 0;
  float range_max = 0;
  float range_step = 0;
  float range_value = 0;
};

bool camera_setting_name_matches(const std::string& name,
                                 const std::string& label) {
  std::string text = name + " " + label;
  std::transform(text.begin(), text.end(), text.begin(),
                 [](unsigned char character) {
                   return static_cast<char>(std::tolower(character));
                 });
  constexpr const char* terms[] = {"iso", "aperture", "f-number", "shutter",
                                    "exposure", "whitebalance", "white balance",
                                    "metering", "imagequality", "image quality",
                                    "quality", "resolution", "sensitivity",
                                    "image format", "imageformat", "file format",
                                    "filetype", "capture format", "captureformat"};
  for (const char* term : terms) {
    if (text.find(term) != std::string::npos) return true;
  }
  return false;
}

void collect_camera_settings(CameraWidget* parent,
                             std::vector<CameraSetting>* settings) {
  CameraWidgetType type;
  const char* name = nullptr;
  const char* label = nullptr;
  if (gp_widget_get_type(parent, &type) >= GP_OK &&
      gp_widget_get_name(parent, &name) >= GP_OK && name != nullptr &&
      gp_widget_get_label(parent, &label) >= GP_OK && label != nullptr &&
      (type == GP_WIDGET_RADIO || type == GP_WIDGET_MENU ||
       type == GP_WIDGET_RANGE) &&
      camera_setting_name_matches(name, label)) {
    CameraSetting setting;
    setting.name = name;
    setting.label = label;
    if (type == GP_WIDGET_RANGE) {
      setting.is_range = true;
      gp_widget_get_range(parent, &setting.range_min, &setting.range_max,
                          &setting.range_step);
      gp_widget_get_value(parent, &setting.range_value);
    } else {
      const char* value = nullptr;
      if (gp_widget_get_value(parent, &value) >= GP_OK && value != nullptr) {
        setting.value = value;
      }
      const int choice_count = gp_widget_count_choices(parent);
      for (int index = 0; index < choice_count; ++index) {
        const char* choice = nullptr;
        if (gp_widget_get_choice(parent, index, &choice) >= GP_OK &&
            choice != nullptr) {
          setting.choices.emplace_back(choice);
        }
      }
    }
    if (setting.is_range || !setting.choices.empty()) {
      settings->push_back(std::move(setting));
    }
  }

  const int child_count = gp_widget_count_children(parent);
  for (int index = 0; index < child_count; ++index) {
    CameraWidget* child = nullptr;
    if (gp_widget_get_child(parent, index, &child) >= GP_OK && child != nullptr) {
      collect_camera_settings(child, settings);
    }
  }
}

CameraWidget* find_camera_setting(CameraWidget* parent, const std::string& name) {
  const char* widget_name = nullptr;
  if (gp_widget_get_name(parent, &widget_name) >= GP_OK && widget_name != nullptr &&
      name == widget_name) {
    return parent;
  }
  const int child_count = gp_widget_count_children(parent);
  for (int index = 0; index < child_count; ++index) {
    CameraWidget* child = nullptr;
    if (gp_widget_get_child(parent, index, &child) >= GP_OK && child != nullptr) {
      if (CameraWidget* found = find_camera_setting(child, name)) return found;
    }
  }
  return nullptr;
}

class GPhoto2Session {
 public:
  ~GPhoto2Session() { close(); }

  bool is_available(bool* available, std::string* error) {
    std::lock_guard<std::mutex> lock(mutex_);
    if (camera_ != nullptr) {
      CameraText summary = {};
      const int result = gp_camera_get_summary(camera_, &summary, context_);
      if (result == GP_OK || result == GP_ERROR_NOT_SUPPORTED) {
        transient_status_failures_ = 0;
        *available = true;
        return true;
      }
      // A busy or slow camera (for example while it writes a shot to the
      // card) is not a disconnect. Keep the session and only reconnect after
      // several consecutive failures.
      if (is_transient_error(result) &&
          ++transient_status_failures_ < kMaxTransientStatusFailures) {
        g_warning("Camera status check was transient (%d, %s); keeping session",
                  result, gp_result_as_string(result));
        *available = true;
        return true;
      }
      g_warning("Camera status check failed (%d, %s); reconnecting", result,
                gp_result_as_string(result));
      close_locked();
    }
    return ensure_camera(available, error);
  }

  bool get_camera_model(std::string* model, std::string* error) {
    std::lock_guard<std::mutex> lock(mutex_);
    bool available = false;
    if (!ensure_camera(&available, error)) {
      return false;
    }
    if (!available) {
      *error = "No libgphoto2 camera is connected.";
      return false;
    }

    CameraAbilities abilities = {};
    const int result = gp_camera_get_abilities(camera_, &abilities);
    if (result < GP_OK) {
      set_gphoto_error("Could not read camera capabilities", result, error);
      close_locked();
      return false;
    }
    *model = abilities.model;
    return true;
  }

  bool get_camera_settings(std::vector<CameraSetting>* settings,
                           std::string* error) {
    std::lock_guard<std::mutex> lock(mutex_);
    bool available = false;
    if (!ensure_camera(&available, error)) return false;
    if (!available) {
      *error = "No libgphoto2 camera is connected.";
      return false;
    }
    CameraWidget* raw_config = nullptr;
    const int result = gp_camera_get_config(camera_, &raw_config, context_);
    if (result < GP_OK || raw_config == nullptr) {
      set_gphoto_error("Could not read camera settings", result, error);
      return false;
    }
    std::unique_ptr<CameraWidget, decltype(&gp_widget_free)> config(raw_config,
                                                                    gp_widget_free);
    collect_camera_settings(config.get(), settings);
    return true;
  }

  bool set_camera_setting(const std::string& name,
                          const std::string& value,
                          std::string* error) {
    std::lock_guard<std::mutex> lock(mutex_);
    bool available = false;
    if (!ensure_camera(&available, error)) return false;
    if (!available) {
      *error = "No libgphoto2 camera is connected.";
      return false;
    }
    CameraWidget* raw_config = nullptr;
    int result = gp_camera_get_config(camera_, &raw_config, context_);
    if (result < GP_OK || raw_config == nullptr) {
      set_gphoto_error("Could not read camera settings", result, error);
      return false;
    }
    std::unique_ptr<CameraWidget, decltype(&gp_widget_free)> config(raw_config,
                                                                    gp_widget_free);
    CameraWidget* setting = find_camera_setting(config.get(), name);
    if (setting == nullptr) {
      *error = "Camera does not support the selected setting.";
      return false;
    }
    CameraWidgetType type;
    if (gp_widget_get_type(setting, &type) < GP_OK) {
      *error = "Could not read the selected camera setting type.";
      return false;
    }
    int set_result = GP_ERROR_BAD_PARAMETERS;
    if (type == GP_WIDGET_RANGE) {
      char* end = nullptr;
      const float numeric_value = std::strtof(value.c_str(), &end);
      if (end != value.c_str() && *end == '\0') {
        set_result = gp_widget_set_value(setting, &numeric_value);
      }
    } else {
      set_result = gp_widget_set_value(setting, value.c_str());
    }
    if (set_result < GP_OK) {
      *error = "Camera rejected the selected setting value.";
      return false;
    }
    result = gp_camera_set_config(camera_, config.get(), context_);
    if (result < GP_OK) {
      set_gphoto_error("Could not apply camera setting", result, error);
      return false;
    }
    return true;
  }

  bool capture_preview(std::vector<uint8_t>* bytes, std::string* error) {
    std::lock_guard<std::mutex> lock(mutex_);
    bool available = false;
    if (!ensure_camera(&available, error)) {
      return false;
    }
    if (!available) {
      *error = "No libgphoto2 camera is connected.";
      return false;
    }

    if (!supports_preview_) {
      *error = "This camera does not support live preview through libgphoto2.";
      return false;
    }

    CameraFile* raw_file = nullptr;
    int result = gp_file_new(&raw_file);
    if (result < GP_OK) {
      set_gphoto_error("Could not allocate a preview buffer", result, error);
      return false;
    }
    std::unique_ptr<CameraFile, decltype(&gp_file_free)> file(raw_file,
                                                              gp_file_free);

    result = gp_camera_capture_preview(camera_, file.get(), context_);
    if (result < GP_OK) {
      set_gphoto_error("Could not capture a camera preview", result, error);
      // A busy camera (e.g. right after a shot) only drops this preview frame;
      // closing the session here would make the next status check fail.
      if (!is_transient_error(result)) close_locked();
      return false;
    }
    return copy_file_data(file.get(), bytes, error);
  }

  bool capture_photo(std::vector<uint8_t>* bytes,
                     std::string* filename,
                     std::string* error) {
    std::lock_guard<std::mutex> lock(mutex_);
    bool available = false;
    if (!ensure_camera(&available, error)) {
      return false;
    }
    if (!available) {
      *error = "No libgphoto2 camera is connected.";
      return false;
    }

    CameraFilePath path = {};
    if (!capture_with_retry(&path, error)) return false;

    CameraFile* raw_file = nullptr;
    int result = gp_file_new(&raw_file);
    if (result < GP_OK) {
      set_gphoto_error("Could not allocate an image buffer", result, error);
      return false;
    }
    std::unique_ptr<CameraFile, decltype(&gp_file_free)> file(raw_file,
                                                              gp_file_free);
    if (!download_with_retry(path, file.get(), error)) return false;

    *filename = path.name;
    return copy_file_data(file.get(), bytes, error);
  }

  bool capture_photo_to_file(const std::string& directory,
                             const std::string& filename,
                             std::string* saved_path,
                             std::string* error) {
    std::lock_guard<std::mutex> lock(mutex_);
    bool available = false;
    if (!ensure_camera(&available, error)) return false;
    if (!available) {
      *error = "No libgphoto2 camera is connected.";
      return false;
    }

    CameraFilePath camera_path = {};
    if (!capture_with_retry(&camera_path, error)) return false;

    const std::string camera_filename(camera_path.name);
    const size_t extension_separator = camera_filename.find_last_of('.');
    if (extension_separator == std::string::npos ||
        extension_separator + 1 >= camera_filename.size()) {
      *error = "The camera returned a filename without an extension.";
      return false;
    }
    std::string extension = camera_filename.substr(extension_separator + 1);
    std::transform(extension.begin(), extension.end(), extension.begin(),
                   [](unsigned char character) {
                     return static_cast<char>(std::tolower(character));
                   });
    if (extension != "jpg" && extension != "jpeg" && extension != "png") {
      *error = "Set the camera image quality to JPEG or PNG before capturing.";
      return false;
    }

    CameraFile* raw_file = nullptr;
    int result = gp_file_new(&raw_file);
    if (result < GP_OK) {
      set_gphoto_error("Could not allocate an image buffer", result, error);
      return false;
    }
    std::unique_ptr<CameraFile, decltype(&gp_file_free)> file(raw_file,
                                                              gp_file_free);
    if (!download_with_retry(camera_path, file.get(), error)) return false;

    *saved_path = directory;
    if (!saved_path->empty() && saved_path->back() != '/') {
      saved_path->push_back('/');
    }
    *saved_path += filename + "." + extension;
    result = gp_file_save(file.get(), saved_path->c_str());
    if (result < GP_OK) {
      set_gphoto_error("Could not save the captured image", result, error);
      saved_path->clear();
      return false;
    }
    // Foto sudah aman di disk: hapus dari kartu kamera agar kartu tidak penuh pelan-pelan (kartu penuh membuat jepret
    // gagal). Kegagalan menghapus diabaikan (mis. kamera menyimpan ke RAM, bukan kartu).
    const int delete_result = gp_camera_file_delete(
        camera_, camera_path.folder, camera_path.name, context_);
    if (delete_result < GP_OK && delete_result != GP_ERROR_NOT_SUPPORTED) {
      g_warning("Could not delete %s/%s from the camera (%d, %s)",
                camera_path.folder, camera_path.name, delete_result,
                gp_result_as_string(delete_result));
    }
    return true;
  }

  void close() {
    std::lock_guard<std::mutex> lock(mutex_);
    close_locked();
  }

 private:
  bool ensure_camera(bool* available, std::string* error) {
    if (camera_ != nullptr) {
      *available = true;
      return true;
    }

    std::unique_ptr<GPContext, decltype(&gp_context_unref)> context(
        gp_context_new(), gp_context_unref);
    if (!context) {
      *error = "Could not create a libgphoto2 context.";
      return false;
    }

    CameraList* raw_cameras = nullptr;
    int result = gp_list_new(&raw_cameras);
    if (result < GP_OK) {
      set_gphoto_error("Could not create a camera list", result, error);
      return false;
    }
    std::unique_ptr<CameraList, decltype(&gp_list_free)> cameras(raw_cameras,
                                                                 gp_list_free);

    result = gp_camera_autodetect(cameras.get(), context.get());
    if (result < GP_OK) {
      set_gphoto_error("Could not detect cameras", result, error);
      return false;
    }
    if (result == 0) {
      *available = false;
      return true;
    }

    const char* model = nullptr;
    const char* port = nullptr;
    if (gp_list_get_name(cameras.get(), 0, &model) < GP_OK ||
        gp_list_get_value(cameras.get(), 0, &port) < GP_OK) {
      *error = "Could not read the detected camera details.";
      return false;
    }

    CameraAbilitiesList* raw_abilities = nullptr;
    result = gp_abilities_list_new(&raw_abilities);
    if (result < GP_OK) {
      set_gphoto_error("Could not create the camera abilities list", result,
                       error);
      return false;
    }
    std::unique_ptr<CameraAbilitiesList, decltype(&gp_abilities_list_free)>
        abilities_list(raw_abilities, gp_abilities_list_free);
    result = gp_abilities_list_load(abilities_list.get(), context.get());
    if (result < GP_OK) {
      set_gphoto_error("Could not load camera drivers", result, error);
      return false;
    }
    const int model_index =
        gp_abilities_list_lookup_model(abilities_list.get(), model);
    if (model_index < GP_OK) {
      *error = "No libgphoto2 driver was found for the detected camera.";
      return false;
    }
    CameraAbilities abilities = {};
    result =
        gp_abilities_list_get_abilities(abilities_list.get(), model_index,
                                        &abilities);
    if (result < GP_OK) {
      set_gphoto_error("Could not read camera driver details", result, error);
      return false;
    }

    GPPortInfoList* raw_ports = nullptr;
    result = gp_port_info_list_new(&raw_ports);
    if (result < GP_OK) {
      set_gphoto_error("Could not create the camera port list", result, error);
      return false;
    }
    std::unique_ptr<GPPortInfoList, decltype(&gp_port_info_list_free)> ports(
        raw_ports, gp_port_info_list_free);
    result = gp_port_info_list_load(ports.get());
    if (result < GP_OK) {
      set_gphoto_error("Could not load camera ports", result, error);
      return false;
    }
    const int port_index = gp_port_info_list_lookup_path(ports.get(), port);
    if (port_index < GP_OK) {
      *error = "Could not find a port for the detected camera.";
      return false;
    }
    GPPortInfo port_info = nullptr;
    result = gp_port_info_list_get_info(ports.get(), port_index, &port_info);
    if (result < GP_OK) {
      set_gphoto_error("Could not read camera port details", result, error);
      return false;
    }

    Camera* raw_camera = nullptr;
    result = gp_camera_new(&raw_camera);
    if (result < GP_OK) {
      set_gphoto_error("Could not create a camera handle", result, error);
      return false;
    }
    std::unique_ptr<Camera, decltype(&gp_camera_free)> camera(raw_camera,
                                                              gp_camera_free);
    result = gp_camera_set_abilities(camera.get(), abilities);
    if (result < GP_OK) {
      set_gphoto_error("Could not configure the camera driver", result, error);
      return false;
    }
    result = gp_camera_set_port_info(camera.get(), port_info);
    if (result < GP_OK) {
      set_gphoto_error("Could not configure the camera port", result, error);
      return false;
    }
    result = gp_camera_init(camera.get(), context.get());
    if (result < GP_OK) {
      set_gphoto_error("Could not open the camera", result, error);
      return false;
    }

    camera_ = camera.release();
    context_ = context.release();
    supports_preview_ =
        (abilities.operations & GP_OPERATION_CAPTURE_PREVIEW) != 0;
    disable_autofocus_if_supported();
    *available = true;
    return true;
  }

  void disable_autofocus_if_supported() {
    // Config widget names vary by camera driver. Only select an explicit
    // manual-focus choice; never invoke action widgets such as autofocusdrive.
    constexpr const char* focus_mode_names[] = {
        "focusmode", "focus_mode", "focus-mode", "afmode", "af-mode"};
    for (const char* name : focus_mode_names) {
      CameraWidget* raw_widget = nullptr;
      if (gp_camera_get_single_config(camera_, name, &raw_widget, context_) <
              GP_OK ||
          raw_widget == nullptr) {
        continue;
      }
      std::unique_ptr<CameraWidget, decltype(&gp_widget_free)> widget(
          raw_widget, gp_widget_free);

      CameraWidgetType type;
      if (gp_widget_get_type(widget.get(), &type) < GP_OK ||
          (type != GP_WIDGET_RADIO && type != GP_WIDGET_MENU)) {
        continue;
      }

      const int choice_count = gp_widget_count_choices(widget.get());
      for (int index = 0; index < choice_count; ++index) {
        const char* choice = nullptr;
        if (gp_widget_get_choice(widget.get(), index, &choice) < GP_OK ||
            choice == nullptr) {
          continue;
        }
        std::string normalized(choice);
        std::transform(normalized.begin(), normalized.end(),
                       normalized.begin(), [](unsigned char character) {
                         return static_cast<char>(std::tolower(character));
                       });
        if (normalized != "mf" &&
            normalized.find("manual") == std::string::npos) {
          continue;
        }

        const int set_value_result =
            gp_widget_set_value(widget.get(), choice);
        if (set_value_result >= GP_OK &&
            gp_camera_set_single_config(camera_, name, widget.get(), context_) >=
                GP_OK) {
          g_message("Disabled autofocus using camera setting '%s'.", name);
          return;
        }
      }
    }

    // Some drivers expose autofocus as a boolean instead of a focus mode.
    CameraWidget* raw_autofocus = nullptr;
    if (gp_camera_get_single_config(camera_, "autofocus", &raw_autofocus,
                                    context_) >= GP_OK &&
        raw_autofocus != nullptr) {
      std::unique_ptr<CameraWidget, decltype(&gp_widget_free)> autofocus(
          raw_autofocus, gp_widget_free);
      CameraWidgetType type;
      int enabled = 0;
      if (gp_widget_get_type(autofocus.get(), &type) >= GP_OK &&
          type == GP_WIDGET_TOGGLE &&
          gp_widget_get_value(autofocus.get(), &enabled) >= GP_OK) {
        if (enabled == 0) {
          g_message("Disabled autofocus using camera setting 'autofocus'.");
          return;
        }
        enabled = 0;
        if (gp_widget_set_value(autofocus.get(), &enabled) >= GP_OK &&
            gp_camera_set_single_config(camera_, "autofocus", autofocus.get(),
                                        context_) >= GP_OK) {
          g_message("Disabled autofocus using camera setting 'autofocus'.");
          return;
        }
      }
    }

    g_message(
        "Camera has no recognized manual-focus setting; autofocus was not changed.");
  }

  bool copy_file_data(CameraFile* file,
                      std::vector<uint8_t>* bytes,
                      std::string* error) {
    const char* data = nullptr;
    unsigned long size = 0;
    const int result = gp_file_get_data_and_size(file, &data, &size);
    if (result < GP_OK) {
      set_gphoto_error("Could not read the camera image data", result, error);
      return false;
    }
    if (size == 0) {
      *error = "The camera returned an empty image.";
      return false;
    }
    bytes->assign(data, data + size);
    return true;
  }

  void close_locked() {
    if (camera_ != nullptr) {
      const int result = gp_camera_exit(camera_, context_);
      if (result < GP_OK) {
        g_warning("Could not close the libgphoto2 camera: %s",
                  gp_result_as_string(result));
      }
      gp_camera_free(camera_);
      camera_ = nullptr;
    }
    if (context_ != nullptr) {
      gp_context_unref(context_);
      context_ = nullptr;
    }
    supports_preview_ = false;
  }

  static bool is_transient_error(int result) {
    return result == GP_ERROR_CAMERA_BUSY || result == GP_ERROR_TIMEOUT;
  }

  static void pause_ms(int milliseconds) {
    std::this_thread::sleep_for(std::chrono::milliseconds(milliseconds));
  }

  // Takes a photo; on failure tries again (up to kCaptureAttempts) so a single
  // glitch does not end the customer's session. A busy camera is simply given
  // time; any other error reopens the USB session first. Must hold mutex_.
  bool capture_with_retry(CameraFilePath* path, std::string* error) {
    int result = GP_ERROR;
    for (int attempt = 1; attempt <= kCaptureAttempts; ++attempt) {
      result = gp_camera_capture(camera_, GP_CAPTURE_IMAGE, path, context_);
      if (result >= GP_OK) return true;
      g_warning("Capture attempt %d/%d failed (%d, %s)", attempt,
                kCaptureAttempts, result, gp_result_as_string(result));
      if (attempt == kCaptureAttempts) break;
      if (is_transient_error(result)) {
        pause_ms(700 * attempt);
        continue;
      }
      close_locked();
      pause_ms(1000);
      bool available = false;
      std::string reopen_error;
      if (!ensure_camera(&available, &reopen_error) || !available) {
        g_warning("Could not reopen the camera after a failed capture: %s",
                  reopen_error.c_str());
        *error = "Could not capture an image: the camera did not reconnect. " +
                 reopen_error;
        return false;
      }
    }
    set_gphoto_error("Could not capture an image", result, error);
    close_locked();
    return false;
  }

  // Downloads the captured file, retrying once so a transient hiccup does not
  // lose a photo that the camera already took. Must hold mutex_.
  bool download_with_retry(const CameraFilePath& path,
                           CameraFile* file,
                           std::string* error) {
    int result = GP_ERROR;
    for (int attempt = 1; attempt <= kDownloadAttempts; ++attempt) {
      result = gp_camera_file_get(camera_, path.folder, path.name,
                                  GP_FILE_TYPE_NORMAL, file, context_);
      if (result >= GP_OK) return true;
      g_warning("Download attempt %d/%d failed (%d, %s)", attempt,
                kDownloadAttempts, result, gp_result_as_string(result));
      if (attempt < kDownloadAttempts) pause_ms(700);
    }
    set_gphoto_error("Could not download the captured image", result, error);
    close_locked();
    return false;
  }

  static void set_gphoto_error(const char* action,
                               int result,
                               std::string* error) {
    *error = std::string(action) + ": " + gp_result_as_string(result);
    if (result == GP_ERROR_IO_USB_CLAIM) {
      // Penyebab tersering di Ubuntu: layanan desktop (gvfs) sudah lebih dulu "memegang" kamera.
      *error += " (kamera dipakai proses lain; matikan gvfs-gphoto2-volume-monitor lalu cabut-pasang USB)";
    }
    // Keep the real libgphoto2 error in the app log for diagnosis.
    g_warning("%s (%d): %s", action, result, gp_result_as_string(result));
  }

  static constexpr int kCaptureAttempts = 3;
  static constexpr int kDownloadAttempts = 2;
  static constexpr int kMaxTransientStatusFailures = 3;
  int transient_status_failures_ = 0;

  Camera* camera_ = nullptr;
  GPContext* context_ = nullptr;
  bool supports_preview_ = false;
  std::mutex mutex_;
};

class LinuxWebcamSession {
 public:
  ~LinuxWebcamSession() { close(); }

  bool capture_frame(std::vector<uint8_t>* bytes,
                     std::string* error) {
    std::lock_guard<std::mutex> lock(mutex_);
    std::call_once(gst_init_once_, []() { gst_init(nullptr, nullptr); });

    if (pipeline_ != nullptr) {
      if (pull_frame(bytes, error)) return true;
      close_locked();
      return false;
    }

    for (int index = 0; index < 16; ++index) {
      const std::string device = "/dev/video" + std::to_string(index);
      if (!g_file_test(device.c_str(), G_FILE_TEST_EXISTS)) continue;
      if (start_device(device, bytes, error, 320, 240)) return true;
    }

    if (error->empty()) {
      *error = "No webcam device was found under /dev/video*.";
    }
    return false;
  }

  void close() {
    std::lock_guard<std::mutex> lock(mutex_);
    close_locked();
  }

 private:
  bool start_device(const std::string& device,
                    std::vector<uint8_t>* bytes,
                    std::string* error,
                    int width,
                    int height) {
    GstElement* pipeline = gst_pipeline_new(nullptr);
    GstElement* source = gst_element_factory_make("v4l2src", nullptr);
    GstElement* convert = gst_element_factory_make("videoconvert", nullptr);
    GstElement* scale = gst_element_factory_make("videoscale", nullptr);
    GstElement* filter = gst_element_factory_make("capsfilter", nullptr);
    GstElement* sink = gst_element_factory_make("appsink", nullptr);
    if (pipeline == nullptr || source == nullptr || convert == nullptr ||
        scale == nullptr || filter == nullptr || sink == nullptr) {
      *error = "GStreamer webcam elements are missing.";
      unref_elements(pipeline, source, convert, scale, filter, sink);
      return false;
    }

    g_object_set(source, "device", device.c_str(), nullptr);
    g_object_set(sink, "max-buffers", 1, "drop", TRUE, "sync", FALSE,
                 nullptr);
    const std::string caps_description =
        "video/x-raw,format=RGBA,width=" + std::to_string(width) +
        ",height=" + std::to_string(height);
    GstCaps* caps = gst_caps_from_string(caps_description.c_str());
    g_object_set(filter, "caps", caps, nullptr);
    gst_caps_unref(caps);

    gst_bin_add_many(GST_BIN(pipeline), source, convert, scale, filter, sink,
                     nullptr);
    if (!gst_element_link_many(source, convert, scale, filter, sink,
                               nullptr)) {
      *error = "Could not configure webcam device " + device + ".";
      gst_object_unref(pipeline);
      return false;
    }

    const GstStateChangeReturn state_result =
        gst_element_set_state(pipeline, GST_STATE_PLAYING);
    if (state_result == GST_STATE_CHANGE_FAILURE) {
      *error = read_pipeline_error(pipeline, "Could not start webcam ");
      gst_element_set_state(pipeline, GST_STATE_NULL);
      gst_object_unref(pipeline);
      return false;
    }

    GstSample* sample = gst_app_sink_try_pull_sample(
        GST_APP_SINK(sink), 3 * GST_SECOND);
    if (sample == nullptr) {
      *error = read_pipeline_error(pipeline,
                                   "Timed out waiting for webcam frame from ");
      gst_element_set_state(pipeline, GST_STATE_NULL);
      gst_object_unref(pipeline);
      return false;
    }

    const bool copied = copy_sample(sample, bytes, error);
    gst_sample_unref(sample);
    if (!copied) {
      gst_element_set_state(pipeline, GST_STATE_NULL);
      gst_object_unref(pipeline);
      return false;
    }

    pipeline_ = pipeline;
    sink_ = GST_APP_SINK(sink);
    device_ = device;
    return true;
  }

  bool pull_frame(std::vector<uint8_t>* bytes, std::string* error) {
    GstSample* sample = gst_app_sink_try_pull_sample(sink_, 3 * GST_SECOND);
    if (sample == nullptr) {
      *error = read_pipeline_error(pipeline_,
                                   "Timed out waiting for webcam frame from ");
      return false;
    }
    const bool copied = copy_sample(sample, bytes, error);
    gst_sample_unref(sample);
    return copied;
  }

  static bool copy_sample(GstSample* sample,
                          std::vector<uint8_t>* bytes,
                          std::string* error) {
    GstBuffer* buffer = gst_sample_get_buffer(sample);
    GstMapInfo map = GST_MAP_INFO_INIT;
    if (buffer == nullptr || !gst_buffer_map(buffer, &map, GST_MAP_READ)) {
      *error = "Could not read a frame from the webcam.";
      return false;
    }
    bytes->assign(map.data, map.data + map.size);
    gst_buffer_unmap(buffer, &map);
    return !bytes->empty();
  }

  static std::string read_pipeline_error(GstElement* pipeline,
                                         const std::string& prefix) {
    GstBus* bus = gst_element_get_bus(pipeline);
    GstMessage* message = gst_bus_pop_filtered(
        bus, static_cast<GstMessageType>(GST_MESSAGE_ERROR));
    gst_object_unref(bus);
    if (message == nullptr) return prefix + "device.";

    GError* error = nullptr;
    gchar* debug = nullptr;
    gst_message_parse_error(message, &error, &debug);
    std::string result = prefix + (error == nullptr ? "device." : error->message);
    if (error != nullptr) g_error_free(error);
    g_free(debug);
    gst_message_unref(message);
    return result;
  }

  static void unref_elements(GstElement* pipeline,
                             GstElement* source,
                             GstElement* convert,
                             GstElement* scale,
                             GstElement* filter,
                             GstElement* sink) {
    if (pipeline != nullptr) gst_object_unref(pipeline);
    if (source != nullptr) gst_object_unref(source);
    if (convert != nullptr) gst_object_unref(convert);
    if (scale != nullptr) gst_object_unref(scale);
    if (filter != nullptr) gst_object_unref(filter);
    if (sink != nullptr) gst_object_unref(sink);
  }

  void close_locked() {
    if (pipeline_ != nullptr) {
      gst_element_set_state(pipeline_, GST_STATE_NULL);
      gst_object_unref(pipeline_);
      pipeline_ = nullptr;
      sink_ = nullptr;
      device_.clear();
    }
  }

  GstElement* pipeline_ = nullptr;
  GstAppSink* sink_ = nullptr;
  std::string device_;
  std::mutex mutex_;
  static std::once_flag gst_init_once_;
};

std::once_flag LinuxWebcamSession::gst_init_once_;

struct _GPhoto2CameraPlugin {
  GObject parent_instance;
  GPhoto2Session* session;
  LinuxWebcamSession* webcam;
};

struct _GPhoto2CameraPluginClass {
  GObjectClass parent_class;
};

using GPhoto2CameraPlugin = _GPhoto2CameraPlugin;
using GPhoto2CameraPluginClass = _GPhoto2CameraPluginClass;

#define GPHOTO2_CAMERA_PLUGIN(obj)                                      \
  (G_TYPE_CHECK_INSTANCE_CAST((obj), gphoto2_camera_plugin_get_type(), \
                              GPhoto2CameraPlugin))

G_DEFINE_TYPE(GPhoto2CameraPlugin,
              gphoto2_camera_plugin,
              G_TYPE_OBJECT)

struct MethodCallData {
  FlMethodCall* method_call;
  std::string method;
  std::string directory;
  std::string filename;
  std::string setting_name;
  std::string setting_value;
};

struct MethodResult {
  bool available = false;
  std::vector<uint8_t> bytes;
  std::string filename;
  std::string file_path;
  std::string camera_model;
  std::vector<CameraSetting> camera_settings;
};

static void destroy_method_call_data(gpointer data) {
  auto* call_data = static_cast<MethodCallData*>(data);
  g_object_unref(call_data->method_call);
  delete call_data;
}

static void destroy_method_result(gpointer data) {
  delete static_cast<MethodResult*>(data);
}

static void camera_operation_thread(GTask* task,
                                    gpointer source_object,
                                    gpointer task_data,
                                    GCancellable* cancellable) {
  (void)cancellable;
  auto* plugin = GPHOTO2_CAMERA_PLUGIN(source_object);
  auto* call_data = static_cast<MethodCallData*>(task_data);
  auto* result = new MethodResult();
  std::string error;
  bool succeeded = false;

  if (call_data->method == "isAvailable") {
    succeeded = plugin->session->is_available(&result->available, &error);
  } else if (call_data->method == "getCameraModel") {
    succeeded =
        plugin->session->get_camera_model(&result->camera_model, &error);
  } else if (call_data->method == "getCameraSettings") {
    succeeded = plugin->session->get_camera_settings(
        &result->camera_settings, &error);
  } else if (call_data->method == "setCameraSetting") {
    succeeded = plugin->session->set_camera_setting(
        call_data->setting_name, call_data->setting_value, &error);
  } else if (call_data->method == "capturePreview") {
    succeeded = plugin->session->capture_preview(&result->bytes, &error);
  } else if (call_data->method == "capturePhoto") {
    succeeded = plugin->session->capture_photo(
        &result->bytes, &result->filename, &error);
  } else if (call_data->method == "capturePhotoToFile") {
    succeeded = plugin->session->capture_photo_to_file(
        call_data->directory, call_data->filename, &result->file_path, &error);
  } else if (call_data->method == "captureWebcamQrFrame") {
    succeeded = plugin->webcam->capture_frame(&result->bytes, &error);
  } else if (call_data->method == "close") {
    plugin->session->close();
    succeeded = true;
  } else if (call_data->method == "closeWebcam") {
    plugin->webcam->close();
    succeeded = true;
  }

  if (!succeeded) {
    delete result;
    g_task_return_new_error(task, G_IO_ERROR, G_IO_ERROR_FAILED, "%s",
                            error.c_str());
    return;
  }
  g_task_return_pointer(task, result, destroy_method_result);
}

static void camera_operation_finished(GObject* source_object,
                                      GAsyncResult* async_result,
                                      gpointer user_data) {
  auto* task = G_TASK(async_result);
  auto* call_data =
      static_cast<MethodCallData*>(g_task_get_task_data(task));
  GError* error = nullptr;
  std::unique_ptr<MethodResult> result(
      static_cast<MethodResult*>(g_task_propagate_pointer(task, &error)));
  if (error != nullptr) {
    fl_method_call_respond_error(call_data->method_call, "camera_error",
                                 error->message, nullptr, nullptr);
    g_error_free(error);
    return;
  }

  g_autoptr(FlValue) value = nullptr;
  if (call_data->method == "isAvailable") {
    value = fl_value_new_bool(result->available);
  } else if (call_data->method == "getCameraModel") {
    value = fl_value_new_string(result->camera_model.c_str());
  } else if (call_data->method == "getCameraSettings") {
    value = fl_value_new_list();
    for (const auto& setting : result->camera_settings) {
      FlValue* item = fl_value_new_map();
      fl_value_set_string_take(item, "name",
                               fl_value_new_string(setting.name.c_str()));
      fl_value_set_string_take(item, "label",
                               fl_value_new_string(setting.label.c_str()));
      fl_value_set_string_take(item, "value",
                               fl_value_new_string(setting.value.c_str()));
      fl_value_set_string_take(item, "isRange",
                               fl_value_new_bool(setting.is_range));
      fl_value_set_string_take(item, "rangeMin",
                               fl_value_new_float(setting.range_min));
      fl_value_set_string_take(item, "rangeMax",
                               fl_value_new_float(setting.range_max));
      fl_value_set_string_take(item, "rangeStep",
                               fl_value_new_float(setting.range_step));
      fl_value_set_string_take(item, "rangeValue",
                               fl_value_new_float(setting.range_value));
      FlValue* choices = fl_value_new_list();
      for (const auto& choice : setting.choices) {
        fl_value_append_take(choices, fl_value_new_string(choice.c_str()));
      }
      fl_value_set_string_take(item, "choices", choices);
      fl_value_append_take(value, item);
    }
  } else if (call_data->method == "capturePreview") {
    value = fl_value_new_uint8_list(result->bytes.data(), result->bytes.size());
  } else if (call_data->method == "capturePhoto") {
    value = fl_value_new_map();
    fl_value_set_string_take(
        value, "bytes",
        fl_value_new_uint8_list(result->bytes.data(), result->bytes.size()));
    fl_value_set_string_take(value, "filename",
                             fl_value_new_string(result->filename.c_str()));
  } else if (call_data->method == "capturePhotoToFile") {
    value = fl_value_new_string(result->file_path.c_str());
  } else if (call_data->method == "captureWebcamQrFrame") {
    value = fl_value_new_uint8_list(result->bytes.data(), result->bytes.size());
  } else {
    value = fl_value_new_null();
  }
  fl_method_call_respond_success(call_data->method_call, value, nullptr);
}

static void gphoto2_camera_plugin_handle_method_call(
    GPhoto2CameraPlugin* plugin,
    FlMethodCall* method_call) {
  const gchar* method = fl_method_call_get_name(method_call);
  if (g_strcmp0(method, "isAvailable") != 0 &&
      g_strcmp0(method, "getCameraModel") != 0 &&
      g_strcmp0(method, "getCameraSettings") != 0 &&
      g_strcmp0(method, "setCameraSetting") != 0 &&
      g_strcmp0(method, "capturePreview") != 0 &&
      g_strcmp0(method, "capturePhoto") != 0 &&
      g_strcmp0(method, "capturePhotoToFile") != 0 &&
      g_strcmp0(method, "close") != 0 &&
      g_strcmp0(method, "captureWebcamQrFrame") != 0 &&
      g_strcmp0(method, "closeWebcam") != 0) {
    fl_method_call_respond_not_implemented(method_call, nullptr);
    return;
  }

  std::string directory;
  std::string filename;
  std::string setting_name;
  std::string setting_value;
  if (g_strcmp0(method, "capturePhotoToFile") == 0) {
    FlValue* args = fl_method_call_get_args(method_call);
    if (args == nullptr || fl_value_get_type(args) != FL_VALUE_TYPE_MAP) {
      fl_method_call_respond_error(method_call, "invalid_arguments",
                                   "directory and filename are required.",
                                   nullptr, nullptr);
      return;
    }
    FlValue* directory_value = fl_value_lookup_string(args, "directory");
    FlValue* filename_value = fl_value_lookup_string(args, "filename");
    if (directory_value == nullptr || filename_value == nullptr ||
        fl_value_get_type(directory_value) != FL_VALUE_TYPE_STRING ||
        fl_value_get_type(filename_value) != FL_VALUE_TYPE_STRING) {
      fl_method_call_respond_error(method_call, "invalid_arguments",
                                   "directory and filename are required.",
                                   nullptr, nullptr);
      return;
    }
    directory = fl_value_get_string(directory_value);
    filename = fl_value_get_string(filename_value);
    if (directory.empty() || filename.empty() ||
        filename.find('/') != std::string::npos ||
        filename.find('\\') != std::string::npos) {
      fl_method_call_respond_error(method_call, "invalid_arguments",
                                   "directory or filename is invalid.",
                                   nullptr, nullptr);
      return;
    }
  }

  if (g_strcmp0(method, "setCameraSetting") == 0) {
    FlValue* args = fl_method_call_get_args(method_call);
    FlValue* name_value =
        args != nullptr && fl_value_get_type(args) == FL_VALUE_TYPE_MAP
            ? fl_value_lookup_string(args, "name")
            : nullptr;
    FlValue* value_value =
        args != nullptr && fl_value_get_type(args) == FL_VALUE_TYPE_MAP
            ? fl_value_lookup_string(args, "value")
            : nullptr;
    if (name_value == nullptr || value_value == nullptr ||
        fl_value_get_type(name_value) != FL_VALUE_TYPE_STRING ||
        fl_value_get_type(value_value) != FL_VALUE_TYPE_STRING) {
      fl_method_call_respond_error(method_call, "invalid_arguments",
                                   "name and value are required.", nullptr,
                                   nullptr);
      return;
    }
    setting_name = fl_value_get_string(name_value);
    setting_value = fl_value_get_string(value_value);
  }

  auto* call_data = new MethodCallData{
      FL_METHOD_CALL(g_object_ref(method_call)), method, directory, filename,
      setting_name, setting_value};
  GTask* task = g_task_new(G_OBJECT(plugin), nullptr,
                           camera_operation_finished, nullptr);
  g_task_set_task_data(task, call_data, destroy_method_call_data);
  g_task_run_in_thread(task, camera_operation_thread);
  g_object_unref(task);
}

static void method_call_cb(FlMethodChannel* channel,
                           FlMethodCall* method_call,
                           gpointer user_data) {
  gphoto2_camera_plugin_handle_method_call(
      GPHOTO2_CAMERA_PLUGIN(user_data), method_call);
}

static void gphoto2_camera_plugin_dispose(GObject* object) {
  auto* plugin = GPHOTO2_CAMERA_PLUGIN(object);
  delete plugin->session;
  plugin->session = nullptr;
  delete plugin->webcam;
  plugin->webcam = nullptr;
  G_OBJECT_CLASS(gphoto2_camera_plugin_parent_class)->dispose(object);
}

static void gphoto2_camera_plugin_class_init(
    GPhoto2CameraPluginClass* klass) {
  G_OBJECT_CLASS(klass)->dispose = gphoto2_camera_plugin_dispose;
}

static void gphoto2_camera_plugin_init(GPhoto2CameraPlugin* self) {
  self->session = new GPhoto2Session();
  self->webcam = new LinuxWebcamSession();
}

}  // namespace

void gphoto2_camera_plugin_register_with_registrar(
    FlPluginRegistrar* registrar) {
  auto* plugin = GPHOTO2_CAMERA_PLUGIN(
      g_object_new(gphoto2_camera_plugin_get_type(), nullptr));

  g_autoptr(FlStandardMethodCodec) codec = fl_standard_method_codec_new();
  g_autoptr(FlMethodChannel) channel =
      fl_method_channel_new(fl_plugin_registrar_get_messenger(registrar),
                            "papyrusphotobox/linux_gphoto2_camera",
                            FL_METHOD_CODEC(codec));
  fl_method_channel_set_method_call_handler(
      channel, method_call_cb, g_object_ref(plugin), g_object_unref);

  g_autoptr(FlMethodChannel) webcam_channel =
      fl_method_channel_new(fl_plugin_registrar_get_messenger(registrar),
                            "papyrusphotobox/linux_webcam",
                            FL_METHOD_CODEC(codec));
  fl_method_channel_set_method_call_handler(
      webcam_channel, method_call_cb, g_object_ref(plugin), g_object_unref);

  g_object_unref(plugin);
}
