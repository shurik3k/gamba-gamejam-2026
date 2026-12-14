shader_type canvas_item;

uniform float how_shaky = 1.0f;
uniform float offset = 0.0f;

// 3D Noise with friendly permission by Inigo Quilez
vec3 hash_noise_range( vec3 p ) {
	p *= mat3(vec3(127.1, 311.7, -53.7), vec3(269.5, 183.3, 77.1), vec3(-301.7, 27.3, 215.3));
	return 2.0 * fract(fract(p)*4375.55) -1.;
}
void vertex() {
	vec3 n_in3p0 = vec3(1.00000, 1.00000, 1.00000);
	float rand_x = mix(-how_shaky, how_shaky, hash_noise_range(n_in3p0+TIME+offset).x);
	
	vec3 n_in6p0 = vec3(1.00000, 1.00000, 1.00000);
	float rand_y = mix(-how_shaky, how_shaky, hash_noise_range(n_in6p0+TIME+offset).y);
	
	
	VERTEX.x += rand_x;
	VERTEX.y += rand_y;

}
