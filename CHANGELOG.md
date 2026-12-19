## 0.2.1

- `mxc_ffi.dll` is built from microsoft/mxc v1.3.0. The Dart API is unchanged.

## 0.2.0

- `mxc_ffi.dll` is built from microsoft/mxc v1.2.0. MXC 1.2.0 adds a field to
  the native error detail, so this version needs a 1.2.0 library.
- `MxcError.details` holds the structured data that MXC reports with an
  error. It can contain policy paths; `toString` does not show it.
- A failed completion poll reports MXC's error message, operation, and native
  code, from `mxc_sandbox_try_wait_with_error`.
- MXC 1.2.0 rejects a ProcessContainer filesystem policy path that is not a
  full Windows path.

## 0.1.2

- Add a runnable example that checks whether MXC can enforce a container
  request without launching it.

## 0.1.1

- `mxc_ffi.dll` is built from microsoft/mxc v1.1.0. The Dart API is unchanged.
- The library is built without Microsoft telemetry routing: MXC 1.1.0 would
  otherwise send Required diagnostic events to Microsoft. The build hook fails
  if the built library contains MXC's routing group.
- MXC 1.1.0 removes the AppContainer fallback tiers of ProcessContainer. A
  host without BaseContainer support is rejected before launch.

## 0.1.0

- First release: `probe`, `spawn`, and `MxcProcess`, ported from
  `@microsoft/mxc-sdk` 1.0.1. `mxc_ffi.dll` built from microsoft/mxc
  v1.0.1 by a kiln build hook.
