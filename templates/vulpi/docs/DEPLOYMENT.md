# Deployment

## Using `@vulpi-apps/cli` via `npm` / `npx` (Recommended)

No global `vulpi` binary is required — `@vulpi-apps/cli` is included in `devDependencies` when paired with a Vite addon (`vulpi-vite-ts`, `vulpi-react`, `vulpi-vue`, `vulpi-svelte`), or can be added with `npm install --save-dev @vulpi-apps/cli`:

```bash
npx vulpi doctor
npx vulpi check
npx vulpi build --profile release
npx vulpi bundle
```

Or via npm scripts when using a Vite addon:

```bash
npm run vulpi:doctor
npm run vulpi:check
npm run vulpi:build
npm run vulpi:bundle
```

- **Linux:** Requires `libgtk-3-dev`, `libwebkit2gtk-4.1-dev`, and `pkg-config`; bundles `.desktop`, `.deb`, `.AppImage`, `.rpm`, or `.tar.gz`.
- **macOS:** Uses system `WKWebView`; bundles `.app`, `.dmg`, or `.pkg`.
- **Windows:** Uses `WebView2` (`WebView2Loader.dll`); bundles `.exe`, NSIS, or WiX `.msi`.
- **Android & iOS (`v0.18.0+`):** Build debug APKs with `npx vulpi build --target android` (Android SDK/NDK + JDK 17), iOS Simulator `.app` / unsigned `.ipa` with `npx vulpi build --target ios-sim|ios` (macOS + Xcode), or serve live rebuilds over LAN with terminal QR code install via `npx vulpi dev --target android|ios-sim`.

## Native V release binary (secondary)

```bash
v -prod -o app .
```

Other CLI install channels: Homebrew (`brew tap vulpi-apps/tap && brew install vulpi`) and Arch Linux AUR (`yay -S vulpi-bin`).
