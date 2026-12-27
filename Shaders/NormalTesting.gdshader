shader_type canvas_item;

varying vec4 some_color;
varying float rate;

void vertex() {
	//some_color = COLOR;
	//some_color.r = UV.x;
	//some_color.g = UV.y;
	//some_color.b = UV.x / UV.y;
}

void fragment() {
	rate = fract(TIME);
	NORMAL_MAP = texture(NORMAL_TEXTURE, UV).rgb;
	
	//COLOR = vec4(COLOR.rgb, COLOR.a + outline.a);
	//COLOR = mix(COLOR, outline * COLOR.a, rate);
	
	// a normal-based fade-out (flickers as is), which may go in x or y direction from normal map
	//COLOR = vec4(COLOR.rgb, COLOR.a - (floor(NORMAL_MAP.r / cos(TIME)) * cos(TIME)));
	
	// a normal-based shimmer
	//COLOR = vec4(COLOR.rgb, COLOR.a - (floor(NORMAL_MAP.x / (UV.x * rate) ) * (UV.x * rate)));
}
