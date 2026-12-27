shader_type canvas_item;

uniform vec3 replacement_color;

void vertex() {
	//VERTEX += vec2(cos(TIME) * 10.0, sin(TIME) * 100.0);

	// flip around a horizontal centerpoint //
	//VERTEX.y = (VERTEX.y) * cos(TIME * 5.0);

	// flip around a vertical centerpoint //
	//VERTEX.x = (VERTEX.x) * cos(TIME * 5.0);

	// Scaling //
	float strength = 1.5;
	float rate = cos(TIME * 5.0);
	float x_anchor = 0.0;
	float y_anchor = 0.0;
	VERTEX = vec2((VERTEX.x - x_anchor) * (strength + rate) + x_anchor, (VERTEX.y - y_anchor) * (strength + rate) + y_anchor); //non-clamped
}

void fragment() {
	float rate = cos(TIME * 5.0);
	float sin_rate = -sin(TIME * 5.0);

	//mask a color - extended

	vec3 rb_sans_g = COLOR.rgb * vec3(1, 0, 0);
	float rb_sum = length(rb_sans_g);
	float rb_mask = step(0.5, rb_sum);
	vec3 start_color = COLOR.rgb * rb_mask;
	float g_mask = (1.0 - rb_mask) * COLOR.g;
	vec3 masked_color = replacement_color * g_mask;
	vec3 output_color = start_color + masked_color;
	//COLOR.rgb = output_color;

	//-------------//

	//mask a color - concise
	float m = step(0.5, length(COLOR.rgb * vec3(1, 0, 1)));
	//COLOR.rgb = m * COLOR.rgb + (1.0 - m) * COLOR.g * replacement_color;
	//-------------//

	//COLOR = vec4(UV.x, UV.y, .50, 1.0); //whole UV mapping

	// -- Channel Modulation -- //
	//COLOR.r = max(cos(TIME * 5.0), COLOR.r); // R channel modulation
	//COLOR.b = max(cos(TIME * 5.0), COLOR.b); // B channel modulation
	//COLOR.a = min(sin_rate, COLOR.a); // A channel modulation

	COLOR.r = max(rate + (UV.y * -0.5), COLOR.r); // modulate a channel vertically downward
	//COLOR.r = max(cos(TIME * 8.0) * (UV.y * 1.25), COLOR.r); // modulate a channel vertically upward
	//COLOR.r = max(cos(TIME * 3.0) - (UV.x * 0.45), COLOR.r); // modulate a channel horizontally rightward
	//COLOR.r = max(cos(TIME * 3.0) * (UV.x * 1.5), COLOR.r); // modulate a channel horizontally leftward

	//modulate a channel from two angles
	COLOR.b =  max( (((UV.x * 0.5) / UV.y) + ((UV.y * 0.25) / UV.x)) * cos(TIME * 40.0) , COLOR.b);

	//COLOR.r = max( ( cos(TIME * 3.0) * (UV.x * 2.0) - (UV.x / 0.3 * UV.y) ) / COLOR.r, COLOR.r); // flat modulate downward
	//COLOR.r = max( ( cos(TIME * 3.0) * (UV.x * 2.0) - (UV.x / UV.y) ) / COLOR.r, COLOR.r); // flat modulate upward

	//COLOR.r = max( ( cos(TIME * 3.0) * (UV.x * 1.5) - (UV.x / 0.33 * UV.x) ) / COLOR.r, COLOR.r); // flat modulate rightward

	//COLOR.g = max( ( cos(TIME * 3.0) * (UV.x / UV.y * 0.75) - (UV.x / 0.5 * UV.x) ) / COLOR.g, COLOR.g); // circular modulate rightward
	//COLOR.g = max( (cos(TIME * 3.0) * (UV.x / UV.y * 1.5) ) / COLOR.a, COLOR.g); // circular modulate rightward

	//if (2 > 1) {COLOR.r = 0.0;}
}
