extends RigidBody2D

var hover: bool = false
var clicked: bool = false
@onready var line_2d: Line2D = $Line2D

func _ready() -> void:
	mouse_entered.connect(enter)
	mouse_exited.connect(exit)


func enter() -> void:
	hover = true
	


func exit() -> void:
	hover = false


func _physics_process(_delta: float) -> void:
	if hover and Input.is_action_just_pressed("lmb"):
		clicked = true
	if clicked:
		line_2d.set_point_position(1,get_local_mouse_position())
		var dist = position.distance_to(get_global_mouse_position())
		line_2d.default_color = Color(dist/300,300-dist/300,0)
	if Input.is_action_just_released("lmb") and clicked:
		line_2d.set_point_position(1,Vector2.ZERO)
		clicked = false
		apply_impulse(-7 * get_local_mouse_position().rotated(rotation))
		


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body == self:
		$"../../../..".beat()
