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

uniform bool use_albedo_texture = false;
uniform sampler2D albedo_texture : source_color, filter_linear_mipmap, repeat_enable;
uniform vec4 shadow_tint : source_color = vec4(0.54, 0.44, 0.36, 1.0);
uniform vec4 highlight_tint : source_color = vec4(1.18, 1.12, 1.02, 1.0);
uniform bool use_emission_texture = false;
uniform sampler2D emission_texture : source_color, filter_linear_mipmap, repeat_enable;
uniform bool use_normal_map = false;
uniform sampler2D normal_texture : hint_normal, filter_linear_mipmap, repeat_enable;
uniform float normal_depth : hint_range(0.0, 2.0) = 1.0;
uniform float cel_band_mid : hint_range(0.0, 0.9) = 0.21;
uniform float cel_band_hi : hint_range(0.1, 0.99) = 0.69;
uniform float cel_softness : hint_range(0.005, 0.2) = 0.03;

void fragment() {
	vec3 surf_col = use_albedo_texture ? (texture(albedo_texture, UV).rgb * base_color.rgb) : base_color.rgb;
	ALBEDO = mix(surf_col, vec3(1.0, 0.96, 0.82), hit_flash);
	ROUGHNESS = 0.52;
	METALLIC = 0.0;
	if (use_normal_map) {
		NORMAL_MAP = texture(normal_texture, UV).rgb;
		NORMAL_MAP_DEPTH = normal_depth;
	}
	vec3 emiss_mask = use_emission_texture ? texture(emission_texture, UV).rgb : vec3(1.0);
	EMISSION = emission_color.rgb * emiss_mask * emission_strength + vec3(1.0, 0.92, 0.72) * (hit_flash * 0.85);
}

void light() {
	float ndotl = dot(NORMAL, LIGHT);
	float lit = clamp(ndotl, 0.0, 1.0) * ATTENUATION;

	// 3-band stylized cel shading: shadow, midtone, highlight
	float band_mid = smoothstep(cel_band_mid - cel_softness, cel_band_mid + cel_softness, lit);
	float band_hi = smoothstep(cel_band_hi - cel_softness, cel_band_hi + cel_softness, lit);

	vec3 shade;
	if (use_albedo_texture) {
		vec3 lit_shadow = ALBEDO * shadow_tint.rgb;
		vec3 lit_hi = min(ALBEDO * highlight_tint.rgb, vec3(1.0));
		shade = mix(mix(lit_shadow, ALBEDO, band_mid), lit_hi, band_hi * 0.38);
	} else {
		shade = mix(shadow_color.rgb, base_color.rgb, band_mid);
		shade = mix(shade, highlight_color.rgb, band_hi * 0.38);
	}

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
