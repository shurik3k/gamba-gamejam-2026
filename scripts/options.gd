extends CanvasLayer




func _ready() -> void:
	$ColorRect/VBoxContainer/Master.set_value_no_signal(AudioServer.get_bus_volume_linear(0))
	$ColorRect/VBoxContainer/Music.set_value_no_signal(AudioServer.get_bus_volume_linear(2))
	$ColorRect/VBoxContainer/SFX.set_value_no_signal(AudioServer.get_bus_volume_linear(1))
	$ColorRect/VBoxContainer/OptionButton.select(0 if TranslationServer.get_locale() == "en" else 1)
	$ColorRect/VBoxContainer/HBoxContainer/FullScreen.set_pressed_no_signal(true if DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN else false)


func _on_master_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_linear(0,value)


func _on_music_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_linear(2,value)



func _on_sfx_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_linear(1,value)


func _on_full_screen_toggled(toggled_on: bool) -> void:
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN if toggled_on else DisplayServer.WINDOW_MODE_WINDOWED)


func _on_exit_pressed() -> void:
	queue_free()


func _on_option_button_item_selected(index: int) -> void:
	if index == 0:
		TranslationServer.set_locale("en")
	elif index == 1:
		TranslationServer.set_locale("ru")
		
