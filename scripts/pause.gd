extends CanvasLayer



func _ready() -> void:
	get_tree().paused = true



func _on_resume_pressed() -> void:
	$VBoxContainer.hide()
	$Label.show()
	$Label.text = "3"
	$Label/Timer.start()
	await $Label/Timer.timeout
	$Label.text = "2"
	$Label/Timer.start()
	await $Label/Timer.timeout
	$Label.text = "1"
	$Label/Timer.start()
	await $Label/Timer.timeout
	get_tree().paused = false
	queue_free()





func _on_exit_pressed() -> void:
	get_tree().quit()


func _on_options_pressed() -> void:
	add_child(preload("uid://c6rit3wecv8xw").instantiate())
