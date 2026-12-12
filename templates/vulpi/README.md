# vulpi

Desktop app starter using [Vulpi](https://github.com/vulpi-apps/vulpi) — web technologies for the interface, native V for logic, system webview (Linux WebKitGTK 4.1, macOS WKWebView, Windows WebView2), deny-by-default capabilities, and typed IPC.

## Status: pin pending release

Vulpi is **not released yet**: there is no stable release, tagged version, or published V package at the time this template was added (upstream `STATUS.md` lists the Create Vlang App template itself as level 1 / next, and the framework release as "Not released"). Therefore:

- `v.mod` declares the dependency by git URL only, with no `@vX.Y.Z` pin:

  ```text
  dependencies: ['https://github.com/vulpi-apps/vulpi']
  ```

- A version pin must be added as soon as Vulpi cuts its first release. Do not invent a tag.
- `main.v` does **not** import `vulpi.runtime` (or `vulpi.window`, `vulpi.webview`, `vulpi.capabilities`, `vulpi.ipc`, `vulpi.platform`) yet, because an unpinned git dependency cannot reliably resolve those modules. It mirrors the upstream `vulpi.runtime` lifecycle and the upstream `examples/minimal` headless pattern instead.

## What you get

- `v.mod` depending on the Vulpi git module (pin pending release, see above)
- `main.v` — minimal **headless** lifecycle (init → window/webview recorded → run → teardown in reverse order) with an in-memory `HeadlessBackend`; no GUI, window, or webview is launched
- `main_test.v` — unit tests for the headless lifecycle and teardown order
- `docs/` — project structure and testing notes

## Setup

```bash
v run .
v test .
```

No `v install` step is required to run or test this starter today, because `main.v` uses only the V standard library. When a Vulpi release exists, install it with:

```bash
v install https://github.com/vulpi-apps/vulpi
```

## Next steps after a Vulpi release

1. Pin the released version in `v.mod` (for example `https://github.com/vulpi-apps/vulpi@v0.1.0`, using the real released tag).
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
