shader_type canvas_item;

uniform vec4 color;
uniform float progress;

void fragment() {
	// Place fragment code here.
	COLOR = texture(TEXTURE, UV + vec2(progress, -progress)) * color;
}
