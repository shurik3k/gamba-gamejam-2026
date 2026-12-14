extends Control

@onready var animation_player: AnimationPlayer = $AnimationPlayer


#@export var microgames_to_preload:PackedStringArray

@onready var label: Label = $Label


func _ready() -> void:
	preaload_microgames()


func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("space") and !animation_player.is_playing():
		animation_player.play("bye")
		await animation_player.animation_finished
		get_tree().change_scene_to_file("res://scenes/cutscene.tscn")



func preaload_microgames() -> void:
	label.show()
	await get_tree().process_frame
	
	var microgames_to_preload: PackedStringArray
	var dir = DirAccess.open("res://objects/microgames/")
	for i in dir.get_files():
		microgames_to_preload.append("res://objects/microgames/"+i)
	
	for i in microgames_to_preload:
		load(i)
		#var a:Node = load(i.resource_path).intantiate()
		#a.hide()
		#a.process_mode = Node.PROCESS_MODE_DISABLED
		#add_child(a)
		#await get_tree().process_frame
		#a.free()
	
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

	label.hide()
