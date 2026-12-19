#ifndef RUNNER_CANON_EDSDK_CAMERA_H_
#define RUNNER_CANON_EDSDK_CAMERA_H_

#include <flutter/method_channel.h>
#include <flutter/standard_method_codec.h>

#include <condition_variable>
#include <functional>
#include <memory>
#include <mutex>
#include <string>
#include <thread>
#include <vector>

#include "EDSDK.h"

class CanonEdsdkCamera {
 public:
  explicit CanonEdsdkCamera(flutter::BinaryMessenger* messenger);
  ~CanonEdsdkCamera();

  CanonEdsdkCamera(const CanonEdsdkCamera&) = delete;
  CanonEdsdkCamera& operator=(const CanonEdsdkCamera&) = delete;

 private:
  using Value = flutter::EncodableValue;
  using Result = flutter::MethodResult<Value>;
  using Task = std::function<void()>;

  void Enqueue(Task task);
  void WorkerLoop();
  void HandleMethod(const std::string& method,
                    std::shared_ptr<Result> result);
  bool Connect(std::string* error);
  void Disconnect();
  bool CapturePreview(std::vector<uint8_t>* bytes, std::string* error);
  bool CaptureImage(std::vector<uint8_t>* bytes,
                    std::string* filename,
                    std::string* error);

  static EdsError EDSCALLBACK HandleObjectEvent(EdsObjectEvent event,
                                                EdsBaseRef object,
                                                EdsVoid* context);
  EdsError DownloadCapturedImage(EdsDirectoryItemRef item);

  std::unique_ptr<flutter::MethodChannel<Value>> channel_;
  std::mutex task_mutex_;
  std::condition_variable task_ready_;
  std::vector<Task> tasks_;
  bool stopping_ = false;
  std::thread worker_;

  bool sdk_initialized_ = false;
  EdsCameraRef camera_ = nullptr;
  std::string camera_model_;
  bool waiting_for_capture_ = false;
  bool capture_received_ = false;
  std::vector<uint8_t> captured_bytes_;
  std::string captured_filename_;
  std::string capture_error_;
};

#endif  // RUNNER_CANON_EDSDK_CAMERA_H_
