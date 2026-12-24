#include <flutter/dart_project.h>
#include <flutter/flutter_view_controller.h>
#include <windows.h>

#include <string>

#include "flutter_window.h"
#include "utils.h"

namespace {

// Held for as long as the app runs. The full and lite builds share one data
// folder, so they share this name too.
constexpr const wchar_t kInstanceMutexName[] =
    L"Local\\SunnahInstitute.TalibAlIlm.Desktop";

std::wstring ExecutableName(DWORD process_id) {
  HANDLE process =
      ::OpenProcess(PROCESS_QUERY_LIMITED_INFORMATION, FALSE, process_id);
  if (!process) return L"";
  wchar_t path[MAX_PATH * 4];
  DWORD length = ARRAYSIZE(path);
  const BOOL ok = ::QueryFullProcessImageNameW(process, 0, path, &length);
  ::CloseHandle(process);
  if (!ok) return L"";
  const std::wstring full(path, length);
  return full.substr(full.find_last_of(L'\\') + 1);
}

// Every Flutter app uses the same window class, so the program name decides.
BOOL CALLBACK FindAppWindow(HWND window, LPARAM result) {
  wchar_t class_name[64];
  if (!::IsWindowVisible(window) ||
      !::GetClassNameW(window, class_name, ARRAYSIZE(class_name)) ||
      std::wstring(class_name) != L"FLUTTER_RUNNER_WIN32_WINDOW") {
    return TRUE;
  }
  DWORD process_id = 0;
  ::GetWindowThreadProcessId(window, &process_id);
  if (process_id == ::GetCurrentProcessId() ||
      ExecutableName(process_id) != ExecutableName(::GetCurrentProcessId())) {
    return TRUE;
  }
  *reinterpret_cast<HWND*>(result) = window;
  return FALSE;
}

// Two copies of the app would write to the same database at once. Returns
// true if this copy may start; otherwise brings the open window forward.
// Waits a few seconds for a copy that is still opening or just closing.
bool ClaimSingleInstance() {
  HANDLE mutex = ::CreateMutexW(nullptr, FALSE, kInstanceMutexName);
  if (!mutex) return true;  // Never block the app over this check.
  for (int i = 0; i < 50; i++) {
    const DWORD wait = ::WaitForSingleObject(mutex, i == 0 ? 0 : 100);
    if (wait == WAIT_OBJECT_0 || wait == WAIT_ABANDONED) return true;
    HWND open_window = nullptr;
    ::EnumWindows(FindAppWindow, reinterpret_cast<LPARAM>(&open_window));
    if (open_window) {
      if (::IsIconic(open_window)) ::ShowWindow(open_window, SW_RESTORE);
      ::SetForegroundWindow(open_window);
      break;
    }
  }
  ::CloseHandle(mutex);
  return false;
}

}  // namespace

int APIENTRY wWinMain(_In_ HINSTANCE instance, _In_opt_ HINSTANCE prev,
                      _In_ wchar_t *command_line, _In_ int show_command) {
  // Attach to console when present (e.g., 'flutter run') or create a
  // new console when running with a debugger.
  if (!::AttachConsole(ATTACH_PARENT_PROCESS) && ::IsDebuggerPresent()) {
    CreateAndAttachConsole();
  }

  if (!ClaimSingleInstance()) return EXIT_SUCCESS;

  // Initialize COM, so that it is available for use in the library and/or
  // plugins.
  ::CoInitializeEx(nullptr, COINIT_APARTMENTTHREADED);

  flutter::DartProject project(L"data");

  std::vector<std::string> command_line_arguments =
      GetCommandLineArguments();

  project.set_dart_entrypoint_arguments(std::move(command_line_arguments));

  FlutterWindow window(project);
  Win32Window::Point origin(10, 10);
  Win32Window::Size size(1280, 720);
  if (!window.Create(L"\u0637\u0627\u0644\u0628 \u0627\u0644\u0639\u0644\u0645", origin, size)) {
    return EXIT_FAILURE;
  }
  window.SetQuitOnClose(true);

  ::MSG msg;
  while (::GetMessage(&msg, nullptr, 0, 0)) {
    ::TranslateMessage(&msg);
    ::DispatchMessage(&msg);
  }

  ::CoUninitialize();
  return EXIT_SUCCESS;
}
