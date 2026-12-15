# Agent notes

Desktop apps via [Vulpi](https://github.com/vulpi-apps/vulpi): web UI, native V logic, system webview.

- Vulpi is pinned in `v.mod` (`https://github.com/vulpi-apps/vulpi@v0.16.10`). Keep `build_app(backend runtime.Backend, ...)` testable headlessly on `runtime.MockBackend` in `*_test.v` so tests never require a display.
- `main.v` wires `vulpi.runtime.WebviewBackend` for real desktop execution (Linux WebKitGTK 4.1, macOS WKWebView, Windows WebView2) and loads `vulpi.config.json` deny-by-default permissions.
- Every IPC command handler must check `capabilities.PermissionSet` explicitly (fail-closed) and assert denial in `*_test.v`.
- Keep new V domain modules at the project root (mirroring `greet/` and `_module_template/`).

## Verify

```bash
# Recommended (no global vulpi install required):
npx @vulpi-apps/cli doctor
npx @vulpi-apps/cli check

# V-native checks (headless MockBackend tests):
v fmt -verify .
v vet .
v test .
```
