# vulpi

Desktop app starter using [Vulpi](https://github.com/vulpi-apps/vulpi) — web technologies for the interface, native V for logic, system webview (Linux WebKitGTK 4.1, macOS WKWebView, Windows WebView2), deny-by-default capabilities, and typed IPC.

## Status: pinned to Vulpi v0.8.0

Vulpi ships an installable root module layout since v0.8.0, so this
template declares the released framework as a real dependency:

```text
dependencies: ['https://github.com/vulpi-apps/vulpi@v0.8.0']
```

`v install` resolves `vulpi.*` imports from that release tag. To work
against a local Vulpi checkout instead, link the checkout root into
`~/.vmodules/vulpi` (`ln -s /path/to/vulpi-apps/vulpi ~/.vmodules/vulpi`);
with the v0.8.0 layout the link target is the repo root, not a
`vulpi/` subdirectory.

## What you get

- `v.mod` pinning Vulpi v0.8.0 (see above)
- `main.v` — drives the real `vulpi.runtime` lifecycle (init → running → stopped) against `runtime.MockBackend`, an in-memory backend that records window creation/destruction; no GUI is launched. It also registers and dispatches a typed `app.title` command.
- `main_test.v` — headless unit tests for the lifecycle, window bookkeeping, and command dispatch
- `docs/` — project structure and testing notes

## Setup

```bash
v install
v run .
v test .
```

The first `v install` downloads the pinned Vulpi release into
`~/.vmodules/vulpi`; after that, builds and tests need no network.

## Next steps

1. Replace `runtime.MockBackend` with a native backend (window + platform webview from `vulpi.window` / `vulpi.webview`) to open a real desktop window; keep unit tests on `MockBackend`.
2. Declare capabilities explicitly (`vulpi.capabilities` is deny-by-default) and route UI calls through typed IPC (`vulpi.ipc`).
3. Bump the `v.mod` pin when a newer Vulpi release is published.

## Verify

```bash
v fmt -verify .
v vet .
v test .
v run .
```

Expected `v run .` output ends with `vulpi: stopped title="Vulpi App" windows_created=1 windows_destroyed=1`.
