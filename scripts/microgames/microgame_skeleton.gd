extends Node2D

@onready var timer: Timer = $Timer
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var color_rect: ColorRect = $ColorRect
var took_photo:bool = false
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var audio_stream_player_2: AudioStreamPlayer = $AudioStreamPlayer2

func _ready() -> void:
	timer.start(randf_range(1.5,5))
	timer.timeout.connect(huh)


func huh() -> void:
	animated_sprite_2d.play()
	audio_stream_player.play(0.18)


func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("space") and !took_photo:
		color_rect.color.a = 1.0
		create_tween().tween_property(color_rect,"color:a",0.0,0.5)
		took_photo = true
		audio_stream_player_2.play()
		if animated_sprite_2d.is_playing():
			animated_sprite_2d.pause()
			audio_stream_player.stop()
			$"../../../".beat()
