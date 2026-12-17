# vulpi

Desktop app starter using [Vulpi](https://github.com/vulpi-apps/vulpi) — web technologies for the interface, native V for logic, system webview (Linux WebKitGTK 4.1, macOS WKWebView, Windows WebView2), deny-by-default capabilities, and typed IPC.

## Status: pinned to Vulpi v0.19.0

This template pins the released Vulpi framework in `v.mod`:

```text
dependencies: ['https://github.com/vulpi-apps/vulpi@v0.19.0']
```

When scaffolded with `create-vlang-app`, `v.mod` `name` is automatically derived from your project directory name so `vulpi inspect` and `vulpi bundle` name the desktop binary and package after your app.

## What you get

- `v.mod` pinning `https://github.com/vulpi-apps/vulpi@v0.19.0`
- `vulpi.config.json` — deny-by-default window, origin, CSP, and capability manifest
- `main.v` — native desktop entrypoint using `vulpi.runtime.WebviewBackend` (`vulpi://app/` custom protocol + `VULPI_DEV_URL` HMR support) and `build_app` seam for headless tests
- `main_test.v` — headless tests on `runtime.MockBackend` asserting lifecycle and deny-by-default capability enforcement
- `greet/` — top-level feature module with unit tests (`_module_template/` included for new modules)
- `frontend/` — embedded zero-bundler HTML/CSS/JS UI calling `window.__vulpi__.invoke`
- `docs/` — M1 documentation (`PROJECT_STRUCTURE.md`, `CONFIGURATION.md`, `TESTING.md`, `DEPLOYMENT.md`)

## Quickstart (`npm` / `npx` — Recommended)

Install the official Vulpi CLI via npm (or run directly with `npx`) — no global `vulpi` binary required:

```bash
npm install --save-dev @vulpi-apps/cli
npx vulpi doctor
npx vulpi check
npx vulpi dev
npx vulpi build --profile release
```

- `npx vulpi doctor` and `npx vulpi check` run out of the box without V installed. `doctor` checks whether **V `0.5.3+`** and OS WebView headers (Linux WebKitGTK 4.1, macOS WKWebView, Windows WebView2) are ready for native `dev` / `build` runs.
- When paired with a frontend addon (`vulpi-vite-ts`, `vulpi-react`, `vulpi-vue`, `vulpi-svelte`), `@vulpi-apps/cli` is pre-wired in `devDependencies` so `npm install` + `npm run vulpi:doctor` / `npm run vulpi:check` / `npm run vulpi:dev` / `npm run vulpi:build` work out of the box.

## Mobile (Android & iOS — Vulpi `v0.19.0+`)

`vulpi.config.json` includes a starter `mobile` configuration (`bundle_id`, `orientation`, `status_bar`, `url_schemes`, `android`, and `ios`), and `frontend/styles.css` uses `--vulpi-safe-area-*` CSS vars. With Vulpi `v0.19.0+` (`vulpi@v0.19.0` in `v.mod` and `@vulpi-apps/cli@^0.19.0`), you can build mobile packages, invoke mobile plugins (`haptics`, `share`, `biometrics`, `geolocation`, `keyboard`, `camera`, runtime `permissions`) and `captureSnapshot`, and launch the LAN QR dev server:

```bash
# Check Android SDK/NDK/JDK or Xcode iOS Simulator readiness
npx vulpi doctor --target android
npx vulpi doctor --target ios-sim

# Build Android APK, iOS Simulator .app, or unsigned iOS .ipa
npx vulpi build --target android
npx vulpi build --target ios-sim
npx vulpi build --target ios

# Start the mobile LAN dev server with terminal QR code install flow
npx vulpi dev --target android
npx vulpi dev --target ios-sim
```

## V-native setup & verify (secondary)

```bash
v install
v fmt -verify .
v vet .
v test .
v run .
```

Other CLI install channels: Homebrew (`brew tap vulpi-apps/tap && brew install vulpi`) and Arch Linux AUR (`yay -S vulpi-bin`).

## Optional addons

- `vulpi-vite-ts` — Vite + TypeScript + `@vulpi-apps/{api,cli,vite-plugin,test}`
- `vulpi-react`, `vulpi-vue`, `vulpi-svelte` — framework Vite + TypeScript presets
- `vulpi-storage-fs` — capability-scoped `vulpi.plugins.storage` + `vulpi.plugins.fs` module
