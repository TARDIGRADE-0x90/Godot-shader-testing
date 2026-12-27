shader_type canvas_item;

varying vec4 some_color;
varying vec4 outline;

uniform float outline_thickness: hint_range(0.0, 10.0, 0.2) = 0.0;

void fragment() {
	outline = (1.0 - COLOR) * outline_thickness * COLOR.a;
	outline.rgb = vec3(0.8, 0.0, 0.2);
	//greyscale 
	//vec3 lum = vec3(0.3, .59 , .11);
	//COLOR.rgb = vec3(dot(lum, COLOR.rgb));
	
	//COLOR = outline;
	COLOR = mix(COLOR, outline, outline.a);
	//COLOR = vec4(COLOR.rgb, COLOR.a + outline.a);
}
