shader_type canvas_item;

void fragment() {
	vec4 color = texture(TEXTURE, UV);
	vec4 base_color = color;
	float rate = mod(TIME * 0.35, 0.25); // multiply time for a frequency; the mod affects delay between next pulse

	//color.a = mix(base_color.a, ( -step(pow((UV.x - 0.5), 2), rate) ) * base_color.a, 0.5 );
	color.a = -step(pow((UV.x - 0.5), 2.), rate) + base_color.a;
	COLOR.a = color.a;
}
