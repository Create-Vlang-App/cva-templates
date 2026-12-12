# Testing

```bash
v fmt -verify .
v vet .
v test .
v run .
```

- `v test .` runs `main_test.v`: title, the real `vulpi.runtime` headless lifecycle (window created on run, destroyed on shutdown), and `app.title` command dispatch. Tests never launch a GUI, window, or webview, and need no display or WebKitGTK.
- `v run .` prints the lifecycle and ends with `vulpi: stopped title="Vulpi App" windows_created=1 windows_destroyed=1`.
- Run `v install` once first: it downloads the Vulpi release pinned in `v.mod` (v0.8.0) into `~/.vmodules`; after that, tests need no network.

## Registry validation (from repo root)

```bash
python3 scripts/ci/validate-registry.py
```

This is the L0 check: it validates `templates.json` against `templates.schema.json` and checks that every registered template has `v.mod`, at least one `*_test.v`, `README.md`, `docs/PROJECT_STRUCTURE.md`, and `docs/TESTING.md` on disk. The script validates the whole registry; it has no per-template scope flag.
