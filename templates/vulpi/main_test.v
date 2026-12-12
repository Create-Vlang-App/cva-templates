module main

fn test_app_title() {
	assert app_title() == 'Vulpi App'
}

fn test_run_app_headless_lifecycle() {
	mut backend := HeadlessBackend{}
	events := run_app(mut backend)
	assert events.len == 10
	assert events[0] == 'runtime.init'
	assert events[1].starts_with('window.create title="Vulpi App"')
	assert events[2].starts_with('webview.create')
	assert events[events.len - 1] == 'runtime.shutdown'
}

fn test_run_app_teardown_order() {
	mut backend := HeadlessBackend{}
	events := run_app(mut backend)
	assert events[4] == 'window.show'
	assert events[5] == 'runtime.run event_loop=start'
	assert events[6] == 'runtime.run event_loop=stop'
	assert events[7] == 'webview.destroy'
	assert events[8] == 'window.destroy'
	assert events[9] == 'runtime.shutdown'
}
