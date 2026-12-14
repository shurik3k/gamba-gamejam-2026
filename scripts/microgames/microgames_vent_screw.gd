extends PinJoint2D


var progress:float = 0.0
var hover:bool = false
@onready var sprite_2d: Sprite2D = $Sprite2D




func _on_area_2d_mouse_entered() -> void:
	hover = true


func _on_area_2d_mouse_exited() -> void:
	hover = false


func _physics_process(delta: float) -> void:
	if progress >= 0.8:
		queue_free()
		return
	if hover and Input.is_action_pressed("lmb"):
		progress += delta
		sprite_2d.rotation += delta * 6
	
