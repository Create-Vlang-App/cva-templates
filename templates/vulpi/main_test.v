module main

import vulpi.runtime

fn test_app_title() {
	assert app_title() == 'Vulpi App'
}

fn test_run_app_headless_lifecycle() {
	mut backend := &runtime.MockBackend{}
	mut app := build_app(backend)!
	assert app.state == .init
	app.run()!
	assert app.is_running()
	assert app.window_id != 0
	assert backend.created_count() == 1
	app.shutdown()!
	assert app.state == .stopped
	assert backend.destroyed_count() == 1
	assert backend.destroyed[0] == app.window_id
}

fn test_app_title_command() {
	mut backend := &runtime.MockBackend{}
	mut app := build_app(backend)!
	assert app.has_command('app.title')
	assert app.dispatch_command('app.title', '')! == 'Vulpi App'
	app.dispatch_command('nope', '') or {
		assert err.msg().contains('unknown command')
		return
	}
	assert false, 'expected unknown command to be denied'
}
