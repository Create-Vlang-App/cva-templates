# Project structure

```text
.
├── main.v                 # entrypoint (module main), headless lifecycle
├── main_test.v            # lifecycle and teardown-order tests
├── v.mod                  # module manifest; no Vulpi dependency until an installable layout ships
├── AGENTS.md
├── README.md
└── docs/
    ├── README.md
    ├── PROJECT_STRUCTURE.md
    └── TESTING.md
```

Entry lives at the project root (`main.v`, `module main`), matching the other base templates in this bank.

## Headless lifecycle

`run_app` in `main.v` records, in order: `runtime.init`, window creation, webview creation, HTML load, window show, event-loop start/stop, then teardown in reverse order (`webview.destroy`, `window.destroy`, `runtime.shutdown`). No GUI, window, or webview is launched; `HeadlessBackend` only records events. This mirrors upstream Vulpi `examples/minimal` and the `vulpi.runtime` state machine (`init` → `running` → `stopped`, window created/destroyed through a backend).

## Where the real Vulpi modules go

Upstream Vulpi (repo `vulpi-apps/vulpi`) has no root `v.mod`; each module under `vulpi/` carries its own `v.mod` (`vulpi.capabilities`, `vulpi.ipc`, `vulpi.platform`, `vulpi.runtime`, `vulpi.webview`, `vulpi.window`), plus the `vulpi` CLI under `cmd/vulpi/`. Once a release is pinned in `v.mod`:

- `vulpi.runtime` replaces `HeadlessBackend` as the lifecycle driver.
- `vulpi.window` and `vulpi.webview` provide the real window and system webview (Linux WebKitGTK 4.1; macOS/Windows upstream backends are not ready and return unsupported errors).
- `vulpi.capabilities` grants native capabilities explicitly (deny-by-default).
- `vulpi.ipc` carries typed messages between the web UI and V code.
- `vulpi.platform` abstracts OS differences.

Until then, new features should stay in `main.v` (or a top-level feature module copied from the pattern used by sibling templates) and must remain testable headlessly.
