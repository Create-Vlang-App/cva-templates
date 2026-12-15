# Project structure

```text
.
├── main.v                 # entrypoint: WebviewBackend + build_app seam
├── main_test.v            # headless MockBackend + capability denial tests
├── vulpi.config.json      # deny-by-default manifest (windows, allow, CSP)
├── v.mod                  # module manifest; pins Vulpi v0.16.10
├── greet/                 # top-level feature module + unit tests
├── _module_template/      # copy-paste scaffold for new feature modules
├── frontend/              # embedded HTML/CSS/JS UI served on vulpi://app/
├── AGENTS.md
├── CONTRIBUTING.md
├── QUALITY.md
├── .env.example
└── docs/
    ├── README.md
    ├── PROJECT_STRUCTURE.md
    ├── CONFIGURATION.md
    ├── TESTING.md
    └── DEPLOYMENT.md
```

## Architecture

- `main.v` exposes `build_app(backend runtime.Backend, perms capabilities.PermissionSet, origin string)` so `main()` drives a real `vulpi.runtime.WebviewBackend` (native OS webview) while `main_test.v` drives `runtime.MockBackend` headlessly.
- New V feature modules belong at the project root (copy `_module_template/` to `<feature>/`) and are imported directly by module name.
