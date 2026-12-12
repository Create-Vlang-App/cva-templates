module main

// Minimal headless Vulpi lifecycle.
//
// This starter intentionally does not launch a GUI, window, or webview,
// and does not import `vulpi.runtime` yet. Vulpi publishes releases
// (v0.6.0 at the time of writing), but it does not yet ship an
// installable root module layout, so there is no `v.mod` dependency
// for V to resolve to the `vulpi.*` modules under `~/.vmodules`
// (see README.md for the link-based setup that works today).
// Instead this file mirrors the `vulpi.runtime` lifecycle contract
// (init -> running -> stopped, via a backend) with an in-memory
// headless backend, exactly as `examples/minimal` in the Vulpi repo
// does. When a Vulpi release is pinned in `v.mod`, replace
// `HeadlessBackend` with the real `vulpi.runtime` backend and keep the
// same `run_app` sequence.

// HeadlessBackend records lifecycle events instead of opening a window.
pub struct HeadlessBackend {
pub mut:
	events []string
}

// log records an event and prints it to stdout.
fn (mut b HeadlessBackend) log(event string) {
	b.events << event
	println('[headless] ${event}')
}

// create_window records window creation without opening a window.
pub fn (mut b HeadlessBackend) create_window(title string, width int, height int) {
	b.log('window.create title="${title}" width=${width} height=${height}')
}

// create_webview records webview creation without opening a webview.
pub fn (mut b HeadlessBackend) create_webview() {
	b.log('webview.create backend=system (Linux WebKitGTK 4.1, macOS WKWebView, Windows WebView2)')
}

// load_html records loading inline HTML into the webview.
pub fn (mut b HeadlessBackend) load_html(html string) {
	b.log('webview.load_html bytes=${html.len}')
}

// show records showing the window.
pub fn (mut b HeadlessBackend) show() {
	b.log('window.show')
}

// run records entering and leaving the runtime event loop.
pub fn (mut b HeadlessBackend) run() {
	b.log('runtime.run event_loop=start')
	b.log('runtime.run event_loop=stop')
}

// close records teardown in reverse creation order.
pub fn (mut b HeadlessBackend) close() {
	b.log('webview.destroy')
	b.log('window.destroy')
	b.log('runtime.shutdown')
}

// run_app runs the minimal application lifecycle against a backend and
// returns the recorded events in order.
pub fn run_app(mut backend HeadlessBackend) []string {
	backend.log('runtime.init')
	backend.create_window('Vulpi App', 800, 600)
	backend.create_webview()
	backend.load_html('<!doctype html><title>Vulpi App</title><h1>Hello from Vulpi</h1>')
	backend.show()
	backend.run()
	backend.close()
	return backend.events.clone()
}

// app_title returns the starter window title.
pub fn app_title() string {
	return 'Vulpi App'
}

fn main() {
	mut backend := HeadlessBackend{}
	events := run_app(mut backend)
	println('vulpi: completed ${events.len} lifecycle events (headless, no window opened)')
}
