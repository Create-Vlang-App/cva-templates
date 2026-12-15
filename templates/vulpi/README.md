# vulpi

Desktop app starter using [Vulpi](https://github.com/vulpi-apps/vulpi) — web technologies for the interface, native V for logic, system webview (Linux WebKitGTK 4.1, macOS WKWebView, Windows WebView2), deny-by-default capabilities, and typed IPC.

## Status: pinned to Vulpi v0.16.10

This template pins the released Vulpi framework in `v.mod`:

```text
dependencies: ['https://github.com/vulpi-apps/vulpi@v0.16.10']
```

When scaffolded with `create-vlang-app`, `v.mod` `name` is automatically derived from your project directory name so `vulpi inspect` and `vulpi bundle` name the desktop binary and package after your app.

## What you get

- `v.mod` pinning `https://github.com/vulpi-apps/vulpi@v0.16.10`
- `vulpi.config.json` — deny-by-default window, origin, CSP, and capability manifest
- `main.v` — native desktop entrypoint using `vulpi.runtime.WebviewBackend` (`vulpi://app/` custom protocol + `VULPI_DEV_URL` HMR support) and `build_app` seam for headless tests
- `main_test.v` — headless tests on `runtime.MockBackend` asserting lifecycle and deny-by-default capability enforcement
- `greet/` — top-level feature module with unit tests (`_module_template/` included for new modules)
- `frontend/` — embedded zero-bundler HTML/CSS/JS UI calling `window.__vulpi__.invoke`
- `docs/` — M1 documentation (`PROJECT_STRUCTURE.md`, `CONFIGURATION.md`, `TESTING.md`, `DEPLOYMENT.md`)

## Setup & verify

```bash
v install
v fmt -verify .
v vet .
v test .
v run .
```

## Optional addons

- `vulpi-vite-ts` — Vite + TypeScript + `@vulpi-apps/{api,cli,vite-plugin,test}`
- `vulpi-react`, `vulpi-vue`, `vulpi-svelte` — framework Vite + TypeScript presets
- `vulpi-storage-fs` — capability-scoped `vulpi.plugins.storage` + `vulpi.plugins.fs` module
