extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$VBoxContainer/Button.pressed.connect(func():
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		$VBoxContainer/Button.mouse_filter = Control.MOUSE_FILTER_IGNORE
		$VBoxContainer/Button2.mouse_filter = Control.MOUSE_FILTER_IGNORE
		$VBoxContainer/Button3.mouse_filter = Control.MOUSE_FILTER_IGNORE
		$AnimationPlayer.play("new_animation")
		await $AnimationPlayer.animation_finished
		get_tree().change_scene_to_file("res://scenes/cutscene.tscn")
	)
	$VBoxContainer/Button2.pressed.connect(func():add_child(preload("res://objects/GUI/options.tscn").instantiate()))
	$VBoxContainer/Button3.pressed.connect(get_tree().quit)
