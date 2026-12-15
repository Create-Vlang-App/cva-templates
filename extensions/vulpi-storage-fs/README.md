# vulpi-storage-fs

Adds a capability-scoped `storage_fs/` module wrapping `vulpi.plugins.storage` and `vulpi.plugins.fs` for `vulpi` desktop apps.

## Overlay module

Ships as a named module `storage_fs/` (`import storage_fs`) so multiple domain addons compose cleanly without colliding under `src/`.

## Capability grants

Enforces deny-by-default permissions (`storage.get`, `storage.set`, `storage.list`, `fs.read`, `fs.write`) before touching disk, and merges those capability names into `v.mod`.

## Verify after scaffold

```bash
# Check environment & manifest (no global vulpi install required):
npx @vulpi-apps/cli doctor
npx @vulpi-apps/cli check

# V-native checks:
v fmt -verify .
v vet .
v test .
```
