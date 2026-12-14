extends Node2D


@onready var button: Button = $Button

func _ready() -> void:
	$Button.connect("pressed",func():
		$Label.text = "MICROGAME_BUTTON_TITLE_WIN"
		$"../../..".beat()
	)
	button.position.y += randf_range(-200,200)
	button.position.x += randf_range(-300,300)
