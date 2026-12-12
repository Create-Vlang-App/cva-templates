# Testing

```bash
v fmt -verify .
v vet .
v test .
v run .
```

- `v test .` runs `main_test.v`: title, headless lifecycle event sequence, and reverse-order teardown. Tests never launch a GUI, window, or webview, and need no display, WebKitGTK, or network access.
- `v run .` prints the recorded lifecycle and ends with `vulpi: completed 10 lifecycle events (headless, no window opened)`.
- No `v install` is needed before testing: `main.v` imports only the V standard library today. The Vulpi git dependency in `v.mod` is declared for the future pinned release (see README.md, "pin pending release").

## Registry validation (from repo root)

```bash
python3 scripts/ci/validate-registry.py
```

This is the L0 check: it validates `templates.json` against `templates.schema.json` and checks that every registered template has `v.mod`, at least one `*_test.v`, `README.md`, `docs/PROJECT_STRUCTURE.md`, and `docs/TESTING.md` on disk. The script validates the whole registry; it has no per-template scope flag.
