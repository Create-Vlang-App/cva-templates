# vulpi

Desktop app starter using [Vulpi](https://github.com/vulpi-apps/vulpi) — web technologies for the interface, native V for logic, system webview (Linux WebKitGTK 4.1, macOS WKWebView, Windows WebView2), deny-by-default capabilities, and typed IPC.

## Status: dependency-free until an installable module layout ships

Vulpi now publishes releases (v0.1.0 through v0.6.0, Linux CLI tarballs),
but it does not yet ship an installable root V module layout, so this
template stays dependency-free on purpose:

- `v.mod` declares no dependencies:

  ```text
  dependencies: []
  ```

- A pinned dependency must be added only when Vulpi ships an installable
  module layout. Do not invent a tag or a module path.
- To import the real `vulpi.*` modules today, link a Vulpi checkout
  (pinned to a release tag) into `~/.vmodules/vulpi`, as
  `vulpi-apps/examples` does in its `plugin-bridge` example:
  `ln -s /path/to/vulpi-apps/vulpi/vulpi ~/.vmodules/vulpi`. That link
  is a local development setup, not a template dependency.
- `main.v` does **not** import `vulpi.runtime` (or `vulpi.window`, `vulpi.webview`, `vulpi.capabilities`, `vulpi.ipc`, `vulpi.platform`) yet, because there is no installable module to resolve those imports from. It mirrors the upstream `vulpi.runtime` lifecycle and the upstream `examples/minimal` headless pattern instead. Upstream `STATUS.md` rates this template at maturity level 5 (integration tested; the scaffold matrix passes).

## What you get

- `v.mod` with no dependencies yet (see above)
- `main.v` — minimal **headless** lifecycle (init → window/webview recorded → run → teardown in reverse order) with an in-memory `HeadlessBackend`; no GUI, window, or webview is launched
- `main_test.v` — unit tests for the headless lifecycle and teardown order
- `docs/` — project structure and testing notes

## Setup

```bash
v run .
v test .
```

No `v install` step is required to run or test this starter today, because `main.v` uses only the V standard library.

## Next steps once Vulpi ships an installable module layout

1. Pin the released version in `v.mod` using the real released tag and module path from that release.
2. Replace `HeadlessBackend` in `main.v` with the real `vulpi.runtime` app/backend, keeping the same lifecycle sequence.
3. Wire `vulpi.window` and the platform webview (`vulpi.webview`) only behind the real backend, never in unit tests.
4. Declare capabilities explicitly (`vulpi.capabilities` is deny-by-default) and route UI calls through typed IPC (`vulpi.ipc`).

## Verify

```bash
v fmt -verify .
v vet .
v test .
v run .
```

Expected `v run .` output ends with `vulpi: completed 10 lifecycle events (headless, no window opened)`.
