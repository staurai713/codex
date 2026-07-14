shader_type spatial;
render_mode unshaded;

uniform vec4 glow_color : source_color = vec4(1.0, 0.45, 0.18, 1.0);

void fragment() {
	ALBEDO = glow_color.rgb;
	EMISSION = glow_color.rgb * 0.5;
}
