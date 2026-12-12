# Testing

```bash
v fmt -verify .
v vet .
v test .
```

- `v test .` runs `main_test.v` and `greet/greet_test.v` headlessly against `runtime.MockBackend` — no display server is launched during tests.
- `main_test.v` asserts both granted command dispatch (`app.greet`, `os.info`) and deny-by-default capability rejection when a command is not granted.
- On Linux, compiling `vulpi.webview` links GTK 3 and WebKitGTK 4.1 (`libgtk-3-dev`, `libwebkit2gtk-4.1-dev`, `pkg-config`).
