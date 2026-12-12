# Contributing

1. Keep changes focused; match existing V module style (`v fmt`).
2. Keep `build_app` testable against `runtime.MockBackend` and add `*_test.v` next to production code (including capability denial assertions for any new IPC command).
3. Run `v fmt -w .`, `v vet .`, and `v test .` before opening a PR.
4. Update `vulpi.config.json` and `docs/` when capabilities, configuration, or bundle steps change.
