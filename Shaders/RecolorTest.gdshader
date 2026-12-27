shader_type canvas_item;

uniform vec3 color_to_replace: source_color;
uniform vec3 replacement_color: source_color;
uniform float tolerance: hint_range(0.0, 1.0, 0.05);

void fragment() {
	float m = step(0.1, length(COLOR.rgb * color_to_replace));
	COLOR.rgb = m * COLOR.rgb + (1.0 - m) * COLOR.g * replacement_color;
}
