shader_type canvas_item;

uniform vec4 flash_color: source_color;
uniform float flash_intensity;

void fragment() {

	if (flash_intensity > 0.0) {
		float rate = mod(TIME, 0.25);
		vec4 color = texture(TEXTURE, UV);
		color = mix(color, flash_color, flash_intensity * color.a * rate);

		COLOR = color;
	}
}
