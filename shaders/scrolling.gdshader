shader_type canvas_item;

uniform float speed = 2.0;

void fragment() {
	vec2 shifted_uv = UV;
	shifted_uv.x += TIME * speed;
	vec4 col = texture(TEXTURE, shifted_uv);
	COLOR = col;
}
