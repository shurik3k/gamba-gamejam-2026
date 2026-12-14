extends CharacterBody2D


const SPEED = 300.0
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var point_light_2d: PointLight2D = $"../PointLight2D"
@onready var timer: Timer = $Timer
var looser:bool = false
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

func _physics_process(_delta: float) -> void:
	if looser:
		modulate = Color.RED
		animated_sprite_2d.play("idle")
		
		return
	var direction := Input.get_vector("left","right","up","down")
	if direction:
		velocity = direction * SPEED
		animated_sprite_2d.play("walk")
		if direction.x != 0:
			if direction.x > 0:
				animated_sprite_2d.flip_h = true
			else:
				animated_sprite_2d.flip_h = false
	else:
		animated_sprite_2d.play("idle")
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.y = move_toward(velocity.y, 0, SPEED)
	
	move_and_slide()
	
	
	point_light_2d.position = lerp(point_light_2d.position,position,0.05)




func tomato() -> void:
	timer.start(randf_range(0.5,1.0))
	add_sibling(preload("uid://cqormf6ee84j3").instantiate())
	
