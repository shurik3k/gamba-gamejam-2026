extends Area2D

const SPEED:float = 200

func _physics_process(delta: float) -> void:
	position += Vector2(1,0).rotated(rotation) * SPEED * delta


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("dude"):
		area.queue_free()
		queue_free()
