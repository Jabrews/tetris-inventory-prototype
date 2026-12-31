shader_type canvas_item;

uniform float low_opacity : hint_range(0.0, 1.0) = 0.2;
uniform float high_opacity : hint_range(0.0, 1.0) = 1.0;
uniform float interval : hint_range(0.01, 10.0) = 0.8;

void fragment() {
	float progress = 0.5 - 0.5 * cos(TIME * TAU / interval);
	float opacity = mix(low_opacity, high_opacity, progress);

	COLOR.a *= opacity;
}
