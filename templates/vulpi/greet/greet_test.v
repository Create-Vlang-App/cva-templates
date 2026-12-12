module greet

fn test_welcome_defaults_and_custom_name() {
	assert welcome('') == 'Hello, Vulpi! Native V backend is online.'
	assert welcome('  "Ada" ') == 'Hello, Ada! Native V backend is online.'
}
