shader_type canvas_item;

varying vec4 some_color;

void vertex() {
	some_color.r = UV.x;
	some_color.g = UV.y;
	some_color.b = UV.x / UV.y;

	VERTEX += 20.;
}

void fragment() {
	COLOR = vec4(some_color.r, some_color.g, some_color.b, COLOR.a);
	// Called for every pixel the material is visible on.
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
