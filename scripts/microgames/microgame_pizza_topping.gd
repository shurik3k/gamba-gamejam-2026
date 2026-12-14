extends Area2D


@export var topping:int = 0
@onready var sprite_2d: Sprite2D = $"Sprite2D"
var create_a_new_one:bool = true

var hover:bool = false


func _ready() -> void:
	mouse_entered.connect(func():hover=true)
	mouse_exited.connect(func():hover=false)
	sprite_2d.rotation_degrees = randf_range(-360,360)
	position.x += randf_range(-30,30)
	position.y += randf_range(-30,30)


func _physics_process(_delta: float) -> void:
	if hover and Input.is_action_just_pressed("lmb") and create_a_new_one:
		var clone = duplicate()
		clone.position = position
		$"../..".dragging = clone
		clone.hover = true
		clone.create_a_new_one = false
		add_sibling(clone)
	if create_a_new_one:
		return
	
	if $"../..".dragging == null and hover and Input.is_action_just_pressed("lmb"):
		$"../..".dragging = self
		create_tween().tween_property(sprite_2d,"scale",Vector2(1.2,1.2),0.25).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	
	if $"../..".dragging == self:
		if Input.is_action_pressed("lmb"):
			position = lerp(position,get_global_mouse_position(),0.1)
			move_to_front()
			
		if Input.is_action_just_released("lmb"):
			$"../..".dragging = null
			create_tween().tween_property(self,"position",get_global_mouse_position(),0.25).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
			create_tween().tween_property(sprite_2d,"scale",Vector2(1,1),0.25).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)
