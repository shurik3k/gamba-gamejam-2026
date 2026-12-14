extends Control

@export_file_path(".tscn") var target: String

func _ready() -> void:
	$Button.connect("pressed",func():get_tree().change_scene_to_file(target))
	
	
	
	
	
