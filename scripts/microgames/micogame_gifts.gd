extends Area2D

@onready var gift_tool: Sprite2D = $Sprite2D2
var dead:bool = false
@onready var marker_2d: Marker2D = $Sprite2D2/Marker2D
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var audio_stream_player_2: AudioStreamPlayer = $AudioStreamPlayer2

func _physics_process(_delta: float) -> void:
	if dead:
		return
	
	gift_tool.look_at(get_global_mouse_position())
	if Input.is_action_just_pressed("lmb"):
		audio_stream_player.play(0.1)
		var gift = preload("uid://v5rnbtc3x1yu").instantiate()
		gift.rotation = gift_tool.rotation
		gift.position = marker_2d.global_position
		add_sibling(gift)


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("dude"):
		area.queue_free()
		$"../../../../".beat()
		gift_tool.hide()
		$Sprite2D.hide()
		$Sprite2D3.show()
		audio_stream_player_2.play()
		


func _on_timer_timeout() -> void:
	var dude = preload("uid://mmel22o7ttml").instantiate()
	dude.target = self
	add_sibling(dude)
