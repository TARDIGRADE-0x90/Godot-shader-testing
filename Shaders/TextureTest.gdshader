shader_type canvas_item;

uniform sampler2D in_tex;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	vec4 color = texture(TEXTURE, UV);
	vec4 base_color = color;
	vec4 loaded_tex = textureLod(in_tex, UV, 0.0);
	float rate = mod(TIME * 0.5, 1.15); // multiply time for a frequency; the mod affects delay between next pulse
	
	color.a = mix(base_color.a, (step(loaded_tex.g, 0.86)) * base_color.a, .55 );
	COLOR.r = color.a;
	// Called for every pixel the material is visible on.
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
