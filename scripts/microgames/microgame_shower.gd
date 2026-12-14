extends CharacterBody2D


const SPEED = 250.0
const JUMP_VEL = 350.0
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
var dead: bool = false
@onready var sinn: AnimatedSprite2D = $SIN
@export var can_jump:bool = false

func _physics_process(delta: float) -> void:
	if !is_on_floor():
		velocity += get_gravity() * delta
	if dead:
		return
	
	if is_on_floor() and can_jump and Input.is_action_just_pressed("space"):
		velocity.y -= JUMP_VEL
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = move_toward(velocity.x, direction * SPEED, SPEED/20)
		animated_sprite_2d.play("walk")
		if velocity.x < 0:
			animated_sprite_2d.flip_h = true
		else:
			animated_sprite_2d.flip_h = false
	else:
		animated_sprite_2d.play("idle")
		velocity.x = move_toward(velocity.x, 0, SPEED/20)
	
	
	if !is_on_floor():
		animated_sprite_2d.play("fall")
	move_and_slide()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body == self:
		$"../../../../".beat()
	


func _on_timer_timeout() -> void:
	add_sibling(preload("uid://boxlamvdfkej6").instantiate())



func die() -> void:
	if dead:
		return
	dead = true
	animated_sprite_2d.play("death")
	$CollisionShape2D.call_deferred("set_disabled",true)
	sinn.show()
	$AudioStreamPlayer.play()
	
