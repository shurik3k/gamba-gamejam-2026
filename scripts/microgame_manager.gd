extends Node2D
class_name MicrogameManager


var score:int = 0
var health:int = 4


@export var microgames_default:Array[Microgame]
var microgames:Array[Microgame] = microgames_default.duplicate()
const MICROGAME_DEFAULT = preload("uid://b3nxkx2bhj8w6")
@export var final_target_score:int = 10
@export_file_path(".tscn") var next_scene:String

@onready var hearts: HBoxContainer = $UI/Hearts

@onready var title: Label = $Title/Title
@onready var animation_player: AnimationPlayer = $Title/AnimationPlayer
@onready var anim_after_microgame: AnimationPlayer = $AnimationPlayer

@export var speed_mult:float = 0.1
@onready var timer: Timer = $Timer
@export var use_music:bool = false
@export_file_path(".tscn") var game_over_screen:String

func _input(event: InputEvent) -> void:
	if event is InputEventKey:

		if event.is_action_pressed("pause"):
			add_child(preload("uid://ckeawgiijoagy").instantiate())


func _ready() -> void:
	if use_music:
		AudioServer.set_bus_mute(3,true)
	
	timer.timeout.connect(pick_microgame)
	for i:Control in hearts.get_children():
		i.material.set("shader_parameter/offset",i.get_index())
	
	if !use_music:
		$Jingles.load_mus("Start")
		$Jingles.beat.connect(music_beat)


func pick_microgame() -> void:
	if score >= final_target_score:
		Engine.time_scale = 1.0
		await get_tree().create_timer(1.3).timeout
		animation_player.play("end")
		await animation_player.animation_finished
		get_tree().change_scene_to_file(next_scene)
		return
	
	if microgames.size() <= 0:
		microgames = microgames_default.duplicate()
	
	var mg = microgames.pop_at( randi_range(0,microgames.size()-1) )
	title.text = mg.title
	animation_player.play("Title")
	
	await get_tree().create_timer(1.3).timeout
	if use_music:
		AudioServer.set_bus_effect_enabled(2,0,false)
	var mg_scene:MicrogameScene = MICROGAME_DEFAULT.instantiate()
	mg_scene.target_scene = mg.microgame_scene
	mg_scene.inverse = mg.inverse
	mg_scene.get_node("Timer").wait_time = mg.time
	mg_scene.finished.connect(microgame_done)
	add_child(mg_scene)


func microgame_done(passed:bool) -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	score += 1
	$UI/TextureRect/Num1.text = str(score).pad_zeros(2)
	
	if score % 5 == 0:
		if !use_music:
			$Jingles.load_mus("SpeedUp")
		else:
			var twn = create_tween()
			twn.tween_property($AudioStreamPlayer,"pitch_scale",0.01,0.5).set_ease(Tween.EASE_OUT)
			twn.tween_property($AudioStreamPlayer,"pitch_scale",Engine.time_scale+speed_mult,2.6).set_ease(Tween.EASE_IN_OUT)
		animation_player.play("SpeedUp")
		await get_tree().create_timer(3.10).timeout
		Engine.time_scale += speed_mult
		for i:AudioStreamPlayer in $Jingles.get_children():
			i.pitch_scale += speed_mult
	
	if passed:
		if !use_music:
			$Jingles.load_mus("Win")
		anim_after_microgame.play("win")
	else:
		health -= 1
		if health != 0:
			hearts.get_child(health).texture = preload("uid://bmlkn28a215hf")
		if !use_music:
			$Jingles.load_mus("Lost")
		else:
			AudioServer.set_bus_effect_enabled(2,0,true)
		anim_after_microgame.play("loose")
	
	if health <= 0:
		print("YOU SUCK!!!!!")
		Engine.time_scale = 1.0
		AudioServer.set_bus_effect_enabled(2,0,false)
		get_tree().change_scene_to_file(game_over_screen)
	else:
		timer.start(2.13)





func music_beat(pos:int) -> void:
	for i:Control in hearts.get_children():
		if pos % 4 == i.get_index():
			i.offset_transform_scale = Vector2(1.5,1.5)
			create_tween().tween_property(i,"offset_transform_scale",Vector2(1,1),0.5).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
		
			
