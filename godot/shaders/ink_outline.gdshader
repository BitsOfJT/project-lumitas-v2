shader_type spatial;
render_mode cull_front, unshaded;

uniform vec4 outline_color : source_color = vec4(0.12, 0.10, 0.09, 1.0);
uniform float outline_width : hint_range(0.002, 0.12) = 0.018;
uniform float distance_scale : hint_range(0.0, 0.01) = 0.0008;
uniform float reference_distance : hint_range(1.0, 50.0) = 12.0;
uniform float min_outline_width : hint_range(0.001, 0.05) = 0.005;
uniform float max_outline_width : hint_range(0.005, 0.15) = 0.045;

void vertex() {
	vec3 world_pos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	float cam_dist = distance(CAMERA_POSITION_WORLD, world_pos);
	float scaled_width = outline_width + (cam_dist - reference_distance) * distance_scale;
	float final_width = clamp(scaled_width, min_outline_width, max_outline_width);
	VERTEX += NORMAL * final_width;
}

void fragment() {
	ALBEDO = outline_color.rgb;
}
