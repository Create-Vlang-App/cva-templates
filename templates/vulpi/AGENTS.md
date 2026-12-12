# Agent notes

Desktop apps via [Vulpi](https://github.com/vulpi-apps/vulpi): web UI, native V logic, system webview.

- Vulpi is pinned in `v.mod` to the released v0.8.0 root-module layout (`https://github.com/vulpi-apps/vulpi@v0.8.0`); `v install` resolves the real `vulpi.*` modules from that tag. Bump the pin only to a published release tag.
- `main.v` is headless by design: it drives the real `vulpi.runtime` lifecycle (`init` → `running` → `stopped`) through `runtime.MockBackend` and must never launch a GUI, window, or webview in tests or CI.
- `main_test.v` asserts the lifecycle: window created on run, destroyed on shutdown, and the `app.title` command dispatch.
- To open a real window, swap `MockBackend` for a native backend; declare capabilities explicitly (deny-by-default in `vulpi.capabilities`) and use typed IPC (`vulpi.ipc`) for UI ↔ V calls.
- Upstream modules this starter uses or will use: `vulpi.runtime` (now), plus `vulpi.capabilities`, `vulpi.ipc`, `vulpi.platform`, `vulpi.window`, `vulpi.webview` (system webview backends: Linux WebKitGTK 4.1, macOS WKWebView, Windows WebView2).

## Verify

```bash
v fmt -verify .
v vet .
v test .
v run .
python3 scripts/ci/validate-registry.py  # from repo root, L0
```
