#include "flutter_window.h"

#include <filesystem>
#include <optional>
#include <string>

#include "flutter/generated_plugin_registrant.h"

FlutterWindow::FlutterWindow(const flutter::DartProject& project)
    : project_(project) {}

FlutterWindow::~FlutterWindow() {}

bool FlutterWindow::OnCreate() {
  if (!Win32Window::OnCreate()) {
    return false;
  }

  RECT frame = GetClientArea();

  // The size here must match the window dimensions to avoid unnecessary surface
  // creation / destruction in the startup path.
  flutter_controller_ = std::make_unique<flutter::FlutterViewController>(
      frame.right - frame.left, frame.bottom - frame.top, project_);
  // Ensure that basic setup of the controller was successful.
  if (!flutter_controller_->engine() || !flutter_controller_->view()) {
    return false;
  }

  wchar_t executable_path[MAX_PATH] = {};
  const DWORD executable_length =
      GetModuleFileNameW(nullptr, executable_path, MAX_PATH);
  if (executable_length > 0 && executable_length < MAX_PATH) {
    const std::filesystem::path application_directory =
        std::filesystem::path(executable_path).parent_path();
    const std::filesystem::path service_path =
        application_directory / L"papyrus_edsdk_bridge.exe";
    if (std::filesystem::exists(service_path)) {
      std::wstring command_line = L"\"" + service_path.wstring() + L"\"";
      STARTUPINFOW startup_info{};
      startup_info.cb = sizeof(startup_info);
      PROCESS_INFORMATION process_info{};
      if (CreateProcessW(service_path.c_str(), command_line.data(), nullptr,
                         nullptr, FALSE, CREATE_NO_WINDOW, nullptr,
                         application_directory.c_str(), &startup_info,
                         &process_info)) {
        CloseHandle(process_info.hThread);
        edsdk_service_process_ = process_info.hProcess;
      } else {
        OutputDebugStringW(L"Could not start the bundled Canon EDSDK service.\n");
      }
    } else {
      OutputDebugStringW(L"Bundled Canon EDSDK service was not found.\n");
    }
  }

  RegisterPlugins(flutter_controller_->engine());
  canon_edsdk_camera_ = std::make_unique<CanonEdsdkCamera>(
      flutter_controller_->engine()->messenger());
  SetChildContent(flutter_controller_->view()->GetNativeWindow());

  flutter_controller_->engine()->SetNextFrameCallback([&]() {
    this->Show();
  });

  // Flutter can complete the first frame before the "show window" callback is
  // registered. The following call ensures a frame is pending to ensure the
  // window is shown. It is a no-op if the first frame hasn't completed yet.
  flutter_controller_->ForceRedraw();

  return true;
}

void FlutterWindow::OnDestroy() {
  StopEdsdkService();
  canon_edsdk_camera_.reset();
  if (flutter_controller_) {
    flutter_controller_ = nullptr;
  }

  Win32Window::OnDestroy();
}

void FlutterWindow::StopEdsdkService() {
  if (edsdk_service_process_ == nullptr) return;
  if (WaitForSingleObject(edsdk_service_process_, 0) == WAIT_TIMEOUT) {
    TerminateProcess(edsdk_service_process_, 0);
    WaitForSingleObject(edsdk_service_process_, 2000);
  }
  CloseHandle(edsdk_service_process_);
  edsdk_service_process_ = nullptr;
}

LRESULT
FlutterWindow::MessageHandler(HWND hwnd, UINT const message,
                              WPARAM const wparam,
                              LPARAM const lparam) noexcept {
  // Give Flutter, including plugins, an opportunity to handle window messages.
  if (flutter_controller_) {
    std::optional<LRESULT> result =
        flutter_controller_->HandleTopLevelWindowProc(hwnd, message, wparam,
                                                      lparam);
    if (result) {
      return *result;
    }
  }

  switch (message) {
    case WM_FONTCHANGE:
      flutter_controller_->engine()->ReloadSystemFonts();
      break;
  }

  return Win32Window::MessageHandler(hwnd, message, wparam, lparam);
}
