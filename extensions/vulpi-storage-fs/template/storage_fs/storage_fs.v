// Module storage_fs provides capability-checked wrappers over
// `vulpi.plugins.storage` and `vulpi.plugins.fs`.
module storage_fs

import vulpi.capabilities
import vulpi.plugins.fs
import vulpi.plugins.storage

// ScopedStorageHost combines a key-value `storage.Store` and a root-confined
// `fs.ScopedFs` behind explicit `capabilities.PermissionSet` checks.
pub struct ScopedStorageHost {
pub:
	// window is the capability window identifier (for example `'main'`).
	window string
	// origin is the expected bridge origin (for example `'vulpi://app'`).
	origin string
	// perms holds the deny-by-default capability grants.
	perms capabilities.PermissionSet
	// store is the persistent file-backed KV store.
	store storage.Store
	// files is the root-confined filesystem handle.
	files fs.ScopedFs
}

// new_scoped_storage_host constructs a `ScopedStorageHost` rooted at
// `data_dir` and `files_dir` for the given `window`, `origin`, and `perms`.
pub fn new_scoped_storage_host(data_dir string, files_dir string, perms capabilities.PermissionSet, window string, origin string) !ScopedStorageHost {
	store := storage.new_store(data_dir)!
	files := fs.new_scoped_fs(files_dir)!
	return ScopedStorageHost{
		window: window
		origin: origin
		perms:  perms
		store:  store
		files:  files
	}
}

fn (h ScopedStorageHost) require(command string) ! {
	if !h.perms.check(command, h.window, h.origin) {
		return error('storage_fs: capability denied for "${command}"')
	}
}

// set_value persists `value` under `key` after verifying `storage.set`.
pub fn (h ScopedStorageHost) set_value(key string, value string) ! {
	h.require('storage.set')!
	h.store.set(key, value)!
}

// get_value retrieves `key` from storage after verifying `storage.get`.
pub fn (h ScopedStorageHost) get_value(key string) !string {
	h.require('storage.get')!
	return h.store.get(key)!
}

// list_keys returns sorted storage keys after verifying `storage.list`.
pub fn (h ScopedStorageHost) list_keys() ![]string {
	h.require('storage.list')!
	return h.store.list()!
}

// write_file writes `content` to relative `path` after verifying `fs.write`.
pub fn (h ScopedStorageHost) write_file(path string, content string) ! {
	h.require('fs.write')!
	h.files.write(path, content)!
}

// read_file reads relative `path` after verifying `fs.read`.
pub fn (h ScopedStorageHost) read_file(path string) !string {
	h.require('fs.read')!
	return h.files.read(path)!
}
