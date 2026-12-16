shader_type spatial;
render_mode diffuse_toon, specular_toon;

uniform vec4 base_color : source_color = vec4(0.82, 0.60, 0.18, 1.0);
uniform vec4 shadow_color : source_color = vec4(0.42, 0.28, 0.09, 1.0);
uniform vec4 highlight_color : source_color = vec4(0.96, 0.86, 0.56, 1.0);
uniform vec4 rim_color : source_color = vec4(0.98, 0.86, 0.52, 1.0);
uniform float rim_strength : hint_range(0.0, 2.0) = 0.26;
uniform float rim_power : hint_range(1.0, 8.0) = 3.6;
uniform float specular_strength : hint_range(0.0, 1.5) = 0.22;
uniform float specular_threshold : hint_range(0.5, 0.99) = 0.90;
uniform vec4 emission_color : source_color = vec4(0.0, 0.0, 0.0, 1.0);
uniform float emission_strength : hint_range(0.0, 6.0) = 0.0;
uniform float hit_flash : hint_range(0.0, 1.0) = 0.0;

void fragment() {
	ALBEDO = mix(base_color.rgb, vec3(1.0, 0.96, 0.82), hit_flash);
	ROUGHNESS = 0.52;
	METALLIC = 0.0;
	EMISSION = emission_color.rgb * emission_strength + vec3(1.0, 0.92, 0.72) * (hit_flash * 0.85);
}

void light() {
	float ndotl = dot(NORMAL, LIGHT);
	float lit = clamp(ndotl, 0.0, 1.0) * ATTENUATION;

	// 3-band stylized cel shading: shadow, midtone, highlight
	float band_mid = smoothstep(0.18, 0.24, lit);
	float band_hi = smoothstep(0.66, 0.72, lit);

	vec3 shade = mix(shadow_color.rgb, base_color.rgb, band_mid);
	shade = mix(shade, highlight_color.rgb, band_hi * 0.38);

	// Crisp cel specular glint
	vec3 half_vec = normalize(LIGHT + VIEW);
	float ndoth = max(dot(NORMAL, half_vec), 0.0);
	float spec = smoothstep(specular_threshold - 0.02, specular_threshold + 0.02, ndoth) * band_mid;

	// Subtle stylized rim highlight on lit edge
	float fresnel = pow(1.0 - clamp(dot(NORMAL, VIEW), 0.0, 1.0), rim_power);
	float rim = smoothstep(0.38, 0.54, fresnel * (0.30 + 0.70 * band_mid));

	DIFFUSE_LIGHT += shade * LIGHT_COLOR * 0.62;
	SPECULAR_LIGHT += (highlight_color.rgb * spec * specular_strength + rim_color.rgb * rim * rim_strength) * LIGHT_COLOR * 0.70;
}
