shader_type spatial;
render_mode diffuse_burley, specular_schlick_ggx;

// Calm warm limestone / travertine kaleidoscope floor (locked Lumitas V2 design standard).
// Low contrast, pale warm stone tones, subtle inlaid geometric seams.
// No hatching, no checkerboard, no high-contrast mosaic, no saturated gold/teal.

uniform float arena_radius = 30.0;
uniform float symmetry_folds = 12.0;

uniform vec3 col_stone_light : source_color = vec3(0.675, 0.635, 0.568);
uniform vec3 col_stone_mid : source_color = vec3(0.630, 0.588, 0.522);
uniform vec3 col_stone_warm : source_color = vec3(0.598, 0.554, 0.488);
uniform vec3 col_inlay_pale : source_color = vec3(0.715, 0.678, 0.614);
uniform vec3 col_seam : source_color = vec3(0.495, 0.456, 0.402);
uniform vec3 col_skirt : source_color = vec3(0.42, 0.41, 0.39);

varying vec3 v_local_pos;

float hash21(vec2 p) {
	p = fract(p * vec2(123.34, 456.21));
	p += dot(p, p + 45.32);
	return fract(p.x * p.y);
}

float value_noise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	float a = hash21(i);
	float b = hash21(i + vec2(1.0, 0.0));
	float c = hash21(i + vec2(0.0, 1.0));
	float d = hash21(i + vec2(1.0, 1.0));
	return mix(mix(a, b, f.x), mix(c, d, f.x), f.y);
}

void vertex() {
	v_local_pos = VERTEX;
}

void fragment() {
	// Outer beveled skirt of the floor cylinder
	if (v_local_pos.y < 0.12) {
		ALBEDO = col_skirt;
		ROUGHNESS = 0.90;
		METALLIC = 0.0;
	} else {
		vec2 p = v_local_pos.xz;
		float r = length(p);
		float rn = clamp(r / arena_radius, 0.0, 1.0);
		float angle = atan(p.y, p.x);

		// 12-fold mirrored polar kaleidoscope wedge
		float sector = (2.0 * PI) / symmetry_folds;
		float a = mod(angle + PI, sector);
		a = abs(a - sector * 0.5);
		float an = a / (sector * 0.5);

		// Folded 2D coordinates scaled calmly for a 30-unit arena
		vec2 kp = vec2(cos(a), sin(a)) * r;

		// Soft organic travertine mineral variation (smooth value noise, never hatching)
		float travertine_soft = value_noise(p * 0.20) * 0.65 + value_noise(p * 0.55 + vec2(11.3, 4.7)) * 0.35;

		// Calm broad geometric bands & mirrored facets (low frequency so it reads as carved stone slabs)
		float diamond = abs(fract(kp.x * 0.14 + kp.y * 0.24) - 0.5) * 2.0;
		float chevron = abs(fract(kp.x * 0.10 - kp.y * 0.18) - 0.5) * 2.0;
		float kaleido_cell = min(diamond, chevron);
		float star_petal = abs(sin(a * symmetry_folds * 0.5 + rn * 6.28318));

		// Base pale warm limestone tones with very gentle modulation
		vec3 color = mix(col_stone_mid, col_stone_light, smoothstep(0.25, 0.78, diamond) * 0.50 + travertine_soft * 0.50);

		// Subtle warm travertine petal bands between center and rim
		float petal_mask = smoothstep(0.45, 0.60, star_petal) * smoothstep(0.14, 0.24, rn) * (1.0 - smoothstep(0.84, 0.92, rn));
		color = mix(color, col_stone_warm, petal_mask * 0.38);

		// Subtle center sanctuary disc (slightly paler honed limestone)
		float center_disc = 1.0 - smoothstep(0.15, 0.175, rn);
		color = mix(color, mix(col_inlay_pale, col_stone_light, an * 0.5), center_disc * 0.55);

		// Subtle concentric inlaid architectural rings
		float ring_1 = 1.0 - smoothstep(0.004, 0.011, abs(rn - 0.165));
		float ring_2 = 1.0 - smoothstep(0.004, 0.010, abs(rn - 0.44));
		float ring_3 = 1.0 - smoothstep(0.004, 0.010, abs(rn - 0.72));
		float ring_4 = 1.0 - smoothstep(0.006, 0.014, abs(rn - 0.92));
		float rings = clamp(ring_1 + ring_2 + ring_3 + ring_4, 0.0, 1.0);

		// Subtle geometric kaleidoscope seams & radial spoke joints
		float geom_seam = (1.0 - smoothstep(0.012, 0.036, kaleido_cell)) * smoothstep(0.17, 0.23, rn) * (1.0 - smoothstep(0.90, 0.94, rn));
		float spoke_dist = abs(sin(a) * r);
		float spoke_seam = (1.0 - smoothstep(0.04, 0.11, spoke_dist)) * smoothstep(0.08, 0.14, rn) * (1.0 - smoothstep(0.92, 0.95, rn));
		float center_star = (1.0 - smoothstep(0.006, 0.016, abs(rn - 0.095 - sin(a * 6.0) * 0.016))) * (1.0 - smoothstep(0.14, 0.16, rn));

		// Pale honed stone inlay border alongside thin recessed stone seams
		float inlay_band = clamp(rings * 0.55 + center_star * 0.6, 0.0, 1.0);
		color = mix(color, col_inlay_pale, inlay_band * 0.35);

		float seam_mask = clamp(max(max(rings * 0.78, geom_seam * 0.62), max(spoke_seam * 0.68, center_star * 0.75)), 0.0, 1.0);
		color = mix(color, col_seam, seam_mask * 0.62);

		// Very subtle warm grounding near outer stone wall
		float rim_soft = mix(1.0, 0.91, smoothstep(0.84, 1.0, rn));

		ALBEDO = color * rim_soft;
		METALLIC = 0.0;
		ROUGHNESS = mix(0.88, 0.78, inlay_band);
		SPECULAR = 0.15;
	}
}
