shader_type canvas_item;

varying float rate;
varying float duration;

vec2 rotate(vec2 uv, vec2 pivot, float angle) {
	mat2 rotation = mat2(vec2(cos(angle), -sin(angle)), vec2(sin(angle), cos(angle)));
	
	uv -= pivot;
	uv * rotation;
	uv += pivot;
	
	return uv;
}

void vertex() {
	float angle = 1.5;
	rate = fract(TIME);
	//rate = mod(TIME * 0.5, 1.25); // multiply time for a frequency; the mod affects delay between next pulse
	
	vec2 base_vertex = VERTEX;
	
	angle *= rate;
	mat2 rotation = mat2(vec2(cos(angle), -sin(angle)), vec2(sin(angle), cos(angle)));
	vec2 translate = vec2(0., -256. * rate);
	
	vec2 rotated_vertex = rotate(VERTEX, vec2(1.5, 1.5 * rate), rate);
	VERTEX += translate;
	//VERTEX = rotate(base_vertex, vec2(0.5, 0.5), angle);
	//VERTEX = rotated_vertex;
}

void fragment() {
	vec4 color = texture(TEXTURE, UV);
	vec4 base_color = color;

	color.a = -step(pow((UV.x - 0.5), 2.), rate) + base_color.a;
	COLOR.a = color.a;
}
