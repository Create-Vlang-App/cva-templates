# Deployment

## Native release binary

```bash
v -prod -o app .
```

## Using the `vulpi` CLI (`@vulpi-apps/cli` or native `vulpi`)

When paired with a Vite addon (`vulpi-vite-ts`, `vulpi-react`, `vulpi-vue`, `vulpi-svelte`) or native `vulpi`:

```bash
vulpi check
vulpi build
vulpi bundle
```

- **Linux:** Requires `libgtk-3-dev`, `libwebkit2gtk-4.1-dev`, and `pkg-config`; bundles `.desktop`, `.deb`, `.AppImage`, `.rpm`, or `.tar.gz`.
- **macOS:** Uses system `WKWebView`; bundles `.app`, `.dmg`, or `.pkg`.
- **Windows:** Uses `WebView2` (`WebView2Loader.dll`); bundles `.exe`, NSIS, or WiX `.msi`.
