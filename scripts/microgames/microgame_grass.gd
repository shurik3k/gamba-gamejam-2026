extends Node2D


@onready var hand: AnimatedSprite2D = $AnimatedSprite2D
var progress:int = 0
@onready var rich_text_label: RichTextLabel = $RichTextLabel

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CONFINED_HIDDEN
	$AudioStreamPlayer.play(32)


func _physics_process(_delta: float) -> void:
	hand.position = get_local_mouse_position()
	
	if Input.is_action_just_pressed("lmb"):
		hand.stop()
		hand.play("touch")
		


func _on_button_button_down() -> void:
	progress += randi_range(1,10)
	rich_text_label.text = "[shake]" + str(progress) + "%"
	if progress >= 100:
		$"../../../".beat()
