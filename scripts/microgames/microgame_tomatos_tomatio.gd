extends Area2D


var rot_speed:float = randf_range(-10,10)
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var sprite_2d_2: Sprite2D = $Sprite2D2

func _ready() -> void:
	position = $"../CharacterBody2D".position + Vector2(randf_range(-300,300),randf_range(-300,300))


func _physics_process(_delta: float) -> void:
	sprite_2d.rotation_degrees += rot_speed


func check() -> void:
	for i in get_overlapping_bodies():
		if i is CharacterBody2D:
			$"../../../../".beat()
			i.looser = true
			i.audio_stream_player.play(0.6)
			queue_free()
			return
			
