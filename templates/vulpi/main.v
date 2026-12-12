// Vulpi desktop application entrypoint.
//
// Uses `vulpi.runtime.WebviewBackend` for native desktop execution
// (WebKitGTK on Linux, WKWebView on macOS, WebView2 on Windows) while
// exposing `build_app` against `runtime.Backend` for headless tests.
module main

import os
import x.json2
import greet
import vulpi.capabilities
import vulpi.ipc
import vulpi.plugins.osinfo
import vulpi.runtime

const default_window_name = 'main'
const default_app_url = 'vulpi://app/index.html'
const default_origin = 'vulpi://app'

// default_permissions returns the deny-by-default PermissionSet for this app.
pub fn default_permissions(origin string) capabilities.PermissionSet {
	mut perms := capabilities.new_permission_set()
	for cmd in ['app.greet', 'os.info'] {
		perms.grant(capabilities.Capability{
			window:  default_window_name
			command: cmd
			scopes:  [origin]
		})
	}
	return perms
}

// require_capability enforces deny-by-default permissions for `command`.
pub fn require_capability(perms capabilities.PermissionSet, window string, origin string, command string) ! {
	if !perms.check(command, window, origin) {
		return error('vulpi.app: capability denied for command "${command}"')
	}
}

// os_info_json returns the JSON-encoded host OS info payload.
pub fn os_info_json() string {
	return json2.encode(osinfo.info())
}

// build_app constructs the runtime.App against `backend`, registering
// capability-checked command handlers for headless and desktop execution.
pub fn build_app(backend runtime.Backend, perms capabilities.PermissionSet, origin string) !runtime.App {
	mut app := runtime.new_app(runtime.AppConfig{
		name:   'Vulpi App'
		title:  'Vulpi App'
		width:  1024
		height: 720
	}, backend)!
	app.register_command_handler('app.greet', fn [perms, origin] (arg string) !string {
		require_capability(perms, default_window_name, origin, 'app.greet')!
		return greet.welcome(arg)
	})!
	app.register_command_handler('os.info', fn [perms, origin] (_ string) !string {
		require_capability(perms, default_window_name, origin, 'os.info')!
		return os_info_json()
	})!
	return app
}

// register_ipc_handlers binds typed IPC handlers onto `wb` for webview calls.
pub fn register_ipc_handlers(mut wb runtime.WebviewBackend, perms capabilities.PermissionSet, origin string) {
	wb.register_command('app.greet', fn [perms, origin] (msg ipc.Message) !string {
		require_capability(perms, default_window_name, origin, 'app.greet')!
		return greet.welcome(msg.payload)
	})
	wb.register_command('os.info', fn [perms, origin] (_ ipc.Message) !string {
		require_capability(perms, default_window_name, origin, 'os.info')!
		return os_info_json()
	})
}

fn load_assets() map[string][]u8 {
	mut assets := {
		'index.html': $embed_file('frontend/index.html').to_bytes()
		'app.js':     $embed_file('frontend/app.js').to_bytes()
		'styles.css': $embed_file('frontend/styles.css').to_bytes()
	}
	dist_dir := os.join_path(os.getwd(), 'dist')
	if os.is_file(os.join_path(dist_dir, 'index.html')) {
		mut dist_assets := map[string][]u8{}
		walk_dist(dist_dir, '', mut dist_assets)
		if dist_assets.len > 0 {
			return dist_assets
		}
	}
	return assets
}

fn walk_dist(base string, rel string, mut out map[string][]u8) {
	cur := if rel == '' { base } else { os.join_path(base, rel) }
	entries := os.ls(cur) or { return }
	for entry in entries {
		child_rel := if rel == '' { entry } else { '${rel}/${entry}' }
		full := os.join_path(base, child_rel)
		if os.is_dir(full) {
			walk_dist(base, child_rel, mut out)
		} else if os.is_file(full) {
			data := os.read_bytes(full) or { continue }
			out[child_rel] = data
		}
	}
}

fn resolve_manifest_path() string {
	candidate := os.join_path(os.getwd(), 'vulpi.config.json')
	if os.is_file(candidate) {
		return candidate
	}
	return ''
}

fn main() {
	dev_url := os.getenv('VULPI_DEV_URL').trim_space()
	initial_url := if dev_url != '' { dev_url } else { default_app_url }
	origin := if dev_url != '' { dev_url } else { default_origin }
	manifest_path := resolve_manifest_path()
	perms := if manifest_path != '' {
		raw := os.read_file(manifest_path) or { '' }
		if raw != '' {
			cfg := capabilities.load_manifest_json(raw) or { capabilities.ManifestConfig{} }
			cfg.to_permission_set()
		} else {
			default_permissions(origin)
		}
	} else {
		default_permissions(origin)
	}
	mut wb := runtime.new_webview_backend(runtime.WebviewBackendConfig{
		window_name:   default_window_name
		url:           initial_url
		debug:         dev_url != ''
		manifest_path: manifest_path
		perms:         perms
		assets:        load_assets()
	}) or { panic(err) }
	register_ipc_handlers(mut wb, perms, origin)
	mut app := build_app(wb, perms, origin) or { panic(err) }
	app.run() or { panic(err) }
	wb.run() or { panic(err) }
}
