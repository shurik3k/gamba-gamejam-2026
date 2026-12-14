extends Area2D


func _ready() -> void:
	body_entered.connect(func(body):
		if body is CharacterBody2D:
			body.die()
		queue_free()
	)
	position.x = randf_range(0,1020)


func _physics_process(delta: float) -> void:
	position.y += 200 * delta
