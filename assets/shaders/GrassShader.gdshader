shader_type canvas_item;

uniform sampler2D overlay_tex: repeat_enable, filter_nearest;
uniform float scale = 0.006944444; // 1 / texture size, e.g. 1 / 144
varying vec2 world_position;

void vertex() {
	// calculate the world position for use in the fragment shader
	world_position = (MODEL_MATRIX * vec4(VERTEX, 0.0, 1.0)).xy;
}

void fragment() {
	// only apply overlay_tex on the #E63326 mask pixels of the original tiles
	float mix_amount = (
		COLOR.r > 0.75 &&
		COLOR.g < 0.35 &&
		COLOR.b < 0.30 &&
		COLOR.a > 0.5
	) ? 1.0 : 0.0;

	// sample the overlay_tex using world_position
	vec4 overlay_color = texture(overlay_tex, world_position * scale);

	// combine original color and overlay color together
	COLOR = mix(COLOR, overlay_color, mix_amount);
}
