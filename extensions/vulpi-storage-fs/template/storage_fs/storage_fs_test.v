module storage_fs

import os
import vulpi.capabilities

fn full_storage_perms(window string, origin string) capabilities.PermissionSet {
	mut perms := capabilities.new_permission_set()
	for cmd in ['storage.get', 'storage.set', 'storage.list', 'fs.read', 'fs.write'] {
		perms.grant(capabilities.Capability{
			window:  window
			command: cmd
			scopes:  [origin]
		})
	}
	return perms
}

fn test_scoped_storage_and_fs_roundtrip() {
	root := os.join_path(os.temp_dir(), 'cva-vulpi-storage-fs-test')
	os.rmdir_all(root) or {}
	defer {
		os.rmdir_all(root) or {}
	}
	data_dir := os.join_path(root, 'kv')
	files_dir := os.join_path(root, 'files')
	perms := full_storage_perms('main', 'vulpi://app')
	host := new_scoped_storage_host(data_dir, files_dir, perms, 'main', 'vulpi://app')!

	host.set_value('theme', 'dark')!
	assert host.get_value('theme')! == 'dark'
	assert host.list_keys()! == ['theme']

	host.write_file('notes/welcome.txt', 'hello vulpi')!
	assert host.read_file('notes/welcome.txt')! == 'hello vulpi'
}

fn test_scoped_storage_and_fs_deny_without_capability() {
	root := os.join_path(os.temp_dir(), 'cva-vulpi-storage-fs-deny')
	os.rmdir_all(root) or {}
	defer {
		os.rmdir_all(root) or {}
	}
	perms := capabilities.new_permission_set()
	host := new_scoped_storage_host(os.join_path(root, 'kv'), os.join_path(root, 'files'),
		perms, 'main', 'vulpi://app')!

	mut set_denied := false
	host.set_value('theme', 'dark') or {
		assert err.msg().contains('capability denied')
		set_denied = true
	}
	assert set_denied

	mut write_denied := false
	host.write_file('note.txt', 'blocked') or {
		assert err.msg().contains('capability denied')
		write_denied = true
	}
	assert write_denied
}

fn test_scoped_fs_blocks_path_traversal() {
	root := os.join_path(os.temp_dir(), 'cva-vulpi-storage-fs-escape')
	os.rmdir_all(root) or {}
	defer {
		os.rmdir_all(root) or {}
	}
	perms := full_storage_perms('main', 'vulpi://app')
	host := new_scoped_storage_host(os.join_path(root, 'kv'), os.join_path(root, 'files'),
		perms, 'main', 'vulpi://app')!

	mut blocked := false
	host.write_file('../escape.txt', 'nope') or {
		assert err.msg().contains('traversal denied')
		blocked = true
	}
	assert blocked
}
