shader_type canvas_item;

uniform vec2 offset;
uniform bool isSelected;
uniform vec4 color;
uniform float progress;


void fragment() {
	// Place fragment code here.
	vec4 col = texture(TEXTURE, UV);
	col *= color;
	
	if (isSelected) {
		float x = mod(UV.x + progress, 2.0);
		if (x > 1.0)
			x = 2.0 - x;
		col.a *= 0.25 + (0.75 * x);
	} else
		col.a *= 0.25;
	COLOR = col;
	
}