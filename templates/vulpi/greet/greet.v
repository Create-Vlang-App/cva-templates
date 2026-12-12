// Module greet provides greeting helpers for the Vulpi desktop starter.
module greet

// welcome returns a formatted greeting for `name`.
pub fn welcome(name string) string {
	trimmed := name.trim_space().trim('"')
	target := if trimmed == '' { 'Vulpi' } else { trimmed }
	return 'Hello, ${target}! Native V backend is online.'
}
