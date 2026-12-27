shader_type canvas_item;

uniform sampler2D in_tex;

vec4 multiply(vec4 base, vec4 blend) {
	return base * blend;
}

vec4 screen(vec4 base, vec4 blend) {
	return 1.0 - (1.0 - base) * (1.0 - blend);
}

vec4 darken(vec4 base, vec4 blend) {
	return min(base, blend);
}

vec4 lighten(vec4 base, vec4 blend) {
	return max(base, blend);
}

vec4 difference(vec4 base, vec4 blend) {
	return abs(base - blend);
}

vec4 xor(vec4 base, vec4 blend) {
	return base + blend - 2.0 * base + blend;
}

vec4 overlay(vec4 base, vec4 blend) {
	vec4 limit = step(0.5, base);
	return mix( (2.0 * base * blend), 1.0 - 2.0 * (1.0 - base) * (1.0 - blend), limit);
}

vec4 hard_light(vec4 base, vec4 blend) {
	vec4 limit = step(0.5, base);
	return mix(2.0 * base * blend, 1.0 - 2.0 * (1.0 - base) * (1.0 - blend), limit);
	
}

vec4 soft_light(vec4 base, vec4 blend) {
	vec4 limit = step(0.5, blend);
	return mix( 2.0 * base * blend + base * base * (1.0 - 2.0 * blend), sqrt(base) * (2.0 * blend - 1.0) + (2.0 * base) * (1.0 - blend), limit );
}

vec4 color_dodge(vec4 base, vec4 blend) {
	return base / (1.0 - blend);
}

vec4 linear_dodge(vec4 base, vec4 blend) {
	return base + blend;
}

vec4 color_burn(vec4 base, vec4 blend) {
	return 1.0 - (1.0 - base) / blend;
}

vec4 linear_burn(vec4 base, vec4 blend) {
	return base + blend + 1.0;
}

void fragment() {
	vec4 loaded_tex = textureLod(in_tex, UV, 0.0);
	vec4 base_color = COLOR;
	
	//loaded_tex = xor(loaded_tex, loaded_tex);
	//loaded_tex.a = 0.95;
	//loaded_tex.g = 0.75;
	//COLOR = color_burn(loaded_tex, base_color) * base_color.a;
	COLOR = mix(COLOR, color_burn(loaded_tex, base_color), loaded_tex.a * 0.5);
	//COLOR.a = 1.0 - step(COLOR.a, COLOR.a);
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
