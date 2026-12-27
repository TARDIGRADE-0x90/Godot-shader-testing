shader_type canvas_item;

void fragment() {
	vec4 color = texture(TEXTURE, UV);
	vec4 base_color = color;
	float rate = mod(TIME * 4.5, 1.15); // multiply time for a frequency; the mod affects delay between next pulse

	// version for a scan line that goes down the sprite
	//color.r = step(UV.y, rate) * (UV.y * 1.75);
	//COLOR = mix(base_color, color + vec4(base_color.r, base_color.g, base_color.b, 0.), 0.45);

	color.a = mix(base_color.a, (step(UV.y, rate) * (UV.y * 1.5)) * base_color.a, .85 );
	COLOR.a = color.a;
}
