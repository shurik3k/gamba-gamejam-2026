extends CanvasLayer
class_name MicrogameScene


signal finished

var inverse:bool = false
var beaten:bool = false
var target_scene:PackedScene

@onready var timer: Timer = $Timer


@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sub_viewport: SubViewport = $SubViewportContainer/SubViewport

@onready var progress_bar: TextureProgressBar = $ProgressBar
@onready var progress_bar_icon: AnimatedSprite2D = $ProgressBar/AnimatedSprite2D


func _ready() -> void:
	timer.timeout.connect(finish)
	sub_viewport.add_child(target_scene.instantiate())
	progress_bar.modulate.a = 0.0
	progress_bar.offset_transform_position_ratio.y = 0.87


func _physics_process(delta: float) -> void:
	if timer.time_left <= 3.0 and !timer.is_stopped():
		progress_bar.offset_transform_position_ratio.y = lerp(progress_bar.offset_transform_position_ratio.y,0.0,0.3)
		progress_bar.modulate.a = move_toward(progress_bar.modulate.a,1.0,delta*5)
		progress_bar.value = lerp(progress_bar.value,snappedf(timer.time_left,0.25),0.5)
		progress_bar_icon.frame = 3-roundi(timer.time_left)
	


func finish() -> void:
	if inverse:
		finished.emit(!beaten)
	else:
		finished.emit(beaten)
	animation_player.play_backwards("Popup")
	create_tween().tween_property(progress_bar,"offset_transform_position_ratio:y",0.87,0.3).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)
	await animation_player.animation_finished
	queue_free()


func beat() -> void:
	if beaten:
		return
	
	beaten = true
	if timer.time_left > 2.0:
		timer.start(2.0)
