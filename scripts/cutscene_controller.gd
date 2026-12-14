extends Control


@export var cutscene:Array[CutsceneFrame]
@export_file_path(".tscn") var target_scene:String
var cur = 0
@onready var color_rect: TextureRect = $ColorRect
@onready var rich_text_label: RichTextLabel = $RichTextLabel
var transition:bool = false
@onready var audio_stream_player_2: AudioStreamPlayer = $AudioStreamPlayer2
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer


func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if event.is_action_pressed("pause") and get_node_or_null("Options") == null:
			add_child(preload("res://objects/GUI/options.tscn").instantiate())

func _ready() -> void:
	rich_text_label.text = cutscene[cur].line
	rich_text_label.visible_characters = 0
	color_rect.texture = cutscene[cur].pic
	color_rect.modulate.a = 0.0
	create_tween().tween_property(color_rect,"modulate:a",1.0,1.0)

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("space") and !transition:
		cur += 1
		
		if cur >= cutscene.size():
			var twn = create_tween()
			twn.set_parallel(true)
			transition = true
			rich_text_label.text = ""
			twn.tween_property(color_rect,"modulate:a",0.0,1.5)
			twn.tween_property(audio_stream_player,"volume_linear",0.0,1.5)
			await twn.finished
			get_tree().change_scene_to_file(target_scene)
			return
		
		rich_text_label.text = cutscene[cur].line
		rich_text_label.visible_characters = 0
		color_rect.texture = cutscene[cur].pic
	


func _on_timer_timeout() -> void:
	if rich_text_label.visible_ratio < 1.0:
		rich_text_label.visible_characters += 1
		
		audio_stream_player_2.play()
