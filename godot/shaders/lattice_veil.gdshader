shader_type spatial;
render_mode cull_disabled, blend_mix, depth_draw_opaque;

// Translucent patterned lattice-veil shader for the Conduit class.
uniform vec4 thread_color : source_color = vec4(0.72, 0.54, 0.18, 1.0);
uniform vec4 accent_color : source_color = vec4(0.16, 0.76, 0.42, 1.0);
uniform vec4 veil_tint : source_color = vec4(0.34, 0.56, 0.44, 1.0);
uniform float grid_scale : hint_range(2.0, 24.0) = 7.5;
uniform float line_width : hint_range(0.02, 0.25) = 0.125;
uniform float fill_alpha : hint_range(0.0, 0.8) = 0.26;
uniform float thread_alpha : hint_range(0.2, 1.0) = 0.94;
uniform float emission_strength : hint_range(0.0, 2.5) = 0.45;

void fragment() {
	// Softly tapered veil silhouette (gently arched top beside head, graceful curved hem at bottom)
	float taper = mix(0.76, 1.0, smoothstep(0.0, 0.40, UV.y));
	float centered_x = abs(UV.x - 0.5) * 2.0;
	if (centered_x > taper) {
		discard;
	}
	float top_curve = 0.06 * centered_x * centered_x;
	float hem_curve = 1.0 - 0.11 * centered_x * centered_x;
	if (UV.y < top_curve || UV.y > hem_curve) {
		discard;
	}

	// Diagonal diamond lattice in UV space
	vec2 uv_rot = vec2(UV.x * 1.15 + UV.y * 1.9, UV.x * 1.15 - UV.y * 1.9) * grid_scale * 0.55;
	vec2 f = abs(fract(uv_rot) - 0.5);
	float dist_to_line = min(f.x, f.y);
	float lattice = 1.0 - smoothstep(line_width * 0.65, line_width, dist_to_line);

	// Luminous emerald diamond nodes at lattice intersections
	float node_dist = length(f);
	float node_glow = 1.0 - smoothstep(line_width * 0.85, line_width * 1.45, node_dist);

	// Crisp woven ornamental border along the shaped panel edges
	float edge_side = taper - centered_x;
	float edge_top = UV.y - top_curve;
	float edge_bot = hem_curve - UV.y;
	float border = 1.0 - smoothstep(0.045, 0.085, min(edge_side, min(edge_top * 2.2, edge_bot * 2.2)));

	float pattern = clamp(max(lattice, border), 0.0, 1.0);
	vec3 col = mix(veil_tint.rgb, thread_color.rgb, pattern);
	col = mix(col, accent_color.rgb, node_glow * 0.72);

	ALBEDO = col;
	ROUGHNESS = 0.42;
	METALLIC = 0.10;
	EMISSION = (thread_color.rgb * pattern * 0.15 + accent_color.rgb * node_glow * 0.75) * emission_strength;
	ALPHA = mix(fill_alpha, thread_alpha, pattern);
}
