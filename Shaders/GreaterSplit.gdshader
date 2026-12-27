shader_type canvas_item;

varying float rate;
varying vec2 uv_center;
varying vec2 base_vertex;

void vertex() {
	rate = fract(TIME) * 60.0;
	uv_center = UV * 2.0 - 1.0;
	
	// 0.5 - 0 || 1 = 0.5 || -0.5
	VERTEX.y += (step(0.5, UV.y) - 0.5) * rate * 0.3;
}

void fragment() {
	COLOR.rgb = vec3(COLOR.r + (rate * 0.01), 0., 0.);
	COLOR.a = COLOR.a - step(abs(uv_center.y), min(fract(TIME), 0.18));
}
