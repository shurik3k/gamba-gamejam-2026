extends Node2D


@onready var lighter: Area2D = $Lighter
@onready var spark: Sprite2D = $Lighter/Sprite2D3
@onready var lighter_spr: Sprite2D = $Lighter/Sprite2D2
@onready var lighter_collision: CollisionShape2D = $Lighter/CollisionShape2D
@onready var audio_stream_player_2: AudioStreamPlayer = $AudioStreamPlayer2
@onready var audio_stream_player_3: AudioStreamPlayer = $AudioStreamPlayer3


var progress:float = 0.0
var cooldown:float = 0.0


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CONFINED_HIDDEN


func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and cooldown <= 0:
		if event.button_index == MouseButton.MOUSE_BUTTON_WHEEL_DOWN:
			progress += 0.1
			print(progress)


func _physics_process(delta: float) -> void:
	lighter.position = lerp(lighter.position,get_global_mouse_position(),0.4)
	if cooldown > 0:
		cooldown -= delta
		return
	
	if progress > 0.0:
		progress -= delta*2
	if progress>=0.6:
		
		progress = 0.0
		cooldown = 0.35
		spark.modulate.a = 1.0
		lighter_spr.position.y = -30
		
		var rng = randi_range(1,4) == 1
		var twn = create_tween()
		twn.set_parallel(true)
		if !rng:
			twn.tween_property(spark,"modulate:a",0.0,0.5)
			audio_stream_player_2.play(0.1)
		else:
			audio_stream_player_3.play(0.1)
			cooldown = 199999
			lighter_collision.disabled = false
		twn.tween_property(lighter_spr,"position:y",0.0,0.5).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)


func _on_area_2d_area_entered(_area: Area2D) -> void:
	$Sprite2D2/Sprite2D3.show()
	$"../../..".beat()
