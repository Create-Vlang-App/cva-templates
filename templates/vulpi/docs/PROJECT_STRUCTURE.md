# Project structure

```text
.
├── main.v                 # entrypoint (module main), headless lifecycle
├── main_test.v            # lifecycle and teardown-order tests
├── v.mod                  # module manifest; pins Vulpi v0.8.0
├── AGENTS.md
├── README.md
└── docs/
    ├── README.md
    ├── PROJECT_STRUCTURE.md
    └── TESTING.md
```

Entry lives at the project root (`main.v`, `module main`), matching the other base templates in this bank.

## Headless lifecycle

`build_app` in `main.v` creates a real `vulpi.runtime` app and registers the `app.title` command. `main` runs it against `runtime.MockBackend`: `run()` creates the (mock) window and moves `init` → `running`; `shutdown()` destroys it and moves to the terminal `stopped` state. No GUI, window, or webview is launched.

## Where the real Vulpi modules go

Upstream Vulpi (repo `vulpi-apps/vulpi`) ships a root `v.mod` since v0.8.0; modules live at the repo root (`capabilities`, `ipc`, `platform`, `runtime`, `webview`, `window`, `bundler`, `updater`, `plugins`), plus the `vulpi` CLI under `cmd/vulpi/`. This template pins that release in `v.mod`:

- `vulpi.runtime` is the lifecycle driver used by `main.v` today.
- `vulpi.window` and `vulpi.webview` provide the real window and system webview (Linux WebKitGTK 4.1, macOS WKWebView, Windows WebView2) when you swap `MockBackend` for a native backend.
- `vulpi.capabilities` grants native capabilities explicitly (deny-by-default).
- `vulpi.ipc` carries typed messages between the web UI and V code.
- `vulpi.platform` abstracts OS differences.

New features should stay in `main.v` (or a top-level feature module copied from the pattern used by sibling templates) and must remain testable headlessly.
