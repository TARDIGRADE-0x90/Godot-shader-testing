shader_type canvas_item;

uniform sampler2D screen_texture: hint_screen_texture;
varying float rate;

void vertex() {
	rate = mod(TIME * 2.5, 3.15);
	// Called for every vertex the material is visible on.
}

void fragment() {
	vec4 color = texture(screen_texture, SCREEN_UV);
	float brightness = (color.r + color.g + color.b) / 3.0 * rate;
	
	if (brightness < 0.95) {
		vec2 pixel_coords = FRAGCOORD.xy;
		//apply only for darker pixels
		if (int(pixel_coords.x) % 2 == 0 && int(pixel_coords.y) % 2 == 0) {
			COLOR = vec4(0.0, 0.0, 0.8, 1.0); //black
		} else {
			COLOR = vec4(0, 0, 0, 0); //transparent
		}
	} else {
		COLOR = vec4(0, 0, 0, 0);
	}
}
