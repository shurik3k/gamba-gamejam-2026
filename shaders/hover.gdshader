shader_type canvas_item;

uniform float hover_spd = 10.0f;
uniform float time_spd = 2.0f;
uniform float offset = 0.0f;
uniform bool horisontal = false;

void vertex() {
	if (horisontal){
		VERTEX.x += sin((TIME+offset)*time_spd)*hover_spd;
	}
	else{
		VERTEX.y += sin((TIME+offset)*time_spd)*hover_spd;
	}
}
