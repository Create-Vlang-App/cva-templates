module main

import vulpi.runtime

// Minimal Vulpi application driven by the real `vulpi.runtime`.
//
// Vulpi ships an installable root module layout since v0.8.0, so this
// template pins the released framework in `v.mod`
// (`https://github.com/vulpi-apps/vulpi@v0.8.0`) and `v install`
// resolves `vulpi.runtime` from that release.
//
// The starter runs headless: it drives the runtime lifecycle
// (init -> running -> stopped) against `runtime.MockBackend`, an
// in-memory backend that records window creation and destruction
// instead of opening a GUI window. Swap `MockBackend` for a native
// backend (window + system webview) to run a real desktop window;
// keep tests on `MockBackend` so they never need a display.

// app_title returns the starter window title.
pub fn app_title() string {
	return 'Vulpi App'
}

// build_app creates the application, registers the starter command,
// and returns it ready to run against `backend`.
pub fn build_app(backend runtime.Backend) !runtime.App {
	mut app := runtime.new_app(runtime.AppConfig{
		name:   'Vulpi App'
		title:  app_title()
		width:  800
		height: 600
	}, backend)!
	app.register_command_handler('app.title', fn (arg string) !string {
		return app_title()
	})!
	return app
}

fn main() {
	mut backend := &runtime.MockBackend{}
	mut app := build_app(backend) or { panic(err) }
	app.run() or { panic(err) }
	println('vulpi: running=${app.is_running()} window_id=${app.window_id}')
	title := app.dispatch_command('app.title', '') or { panic(err) }
	app.shutdown() or { panic(err) }
	println('vulpi: stopped title="${title}" windows_created=${backend.created_count()} windows_destroyed=${backend.destroyed_count()}')
}
