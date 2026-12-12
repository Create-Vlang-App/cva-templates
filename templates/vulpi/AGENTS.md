# Agent notes

Desktop apps via [Vulpi](https://github.com/vulpi-apps/vulpi): web UI, native V logic, system webview.

- Vulpi is released (v0.6.0) but has no installable root module layout yet: `v.mod` declares no dependencies. Do not invent a tag or module path, and do not add an import of `vulpi.*` until a released layout resolves it; the documented `~/.vmodules/vulpi` link (README.md) is the supported way to import the real modules today.
- `main.v` is headless by design: it mirrors the `vulpi.runtime` lifecycle (`init` → `running` → `stopped`) through `HeadlessBackend` and must never launch a GUI, window, or webview in tests or CI.
- Keep the lifecycle sequence in `run_app` in creation order, with teardown in reverse order; `main_test.v` asserts that order.
- When a Vulpi release lands: pin it in `v.mod`, replace `HeadlessBackend` with the real `vulpi.runtime` backend, declare capabilities explicitly (deny-by-default in `vulpi.capabilities`), and use typed IPC (`vulpi.ipc`) for UI ↔ V calls.
- Upstream modules this starter will use: `vulpi.capabilities`, `vulpi.ipc`, `vulpi.platform`, `vulpi.window`, `vulpi.runtime`, `vulpi.webview` (Linux WebKitGTK backend upstream; macOS/Windows return explicit unsupported errors until their backends land).

## Verify

```bash
v fmt -verify .
v vet .
v test .
v run .
python3 scripts/ci/validate-registry.py  # from repo root, L0
```
