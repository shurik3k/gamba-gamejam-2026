extends Area2D


var target:Node2D
const SPEED:float = 200


func _ready() -> void:
	position.x = randf_range(-500,1020+500)
	position.y = -200


func _physics_process(delta: float) -> void:
	if target != null:
		position += (target.position - position).normalized() * SPEED * delta
