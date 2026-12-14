extends CharacterBody3D


const SPEED = 6.5
const JUMP_VELOCITY = 5.0
@onready var camera_3d: Camera3D = $Camera3D
@onready var ray_cast_3d: RayCast3D = $Camera3D/RayCast3D
@onready var mesh_instance_3d: MeshInstance3D = $"../Target/MeshInstance3D"
@onready var target: StaticBody3D = $"../Target"
@export var can_jump:bool = false

var progress:float = 0.0

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		var dx = -event.relative.x * 0.005
		var dy = -event.relative.y * 0.005
		#canvas_layer.handsOffset += Vector2(dx,clamp(dy,0,6546)) * 50
		rotate_y(dx)
		camera_3d.rotation.x = clamp(camera_3d.rotation.x+dy, -PI/2.1, PI/2.1)


func _physics_process(delta: float) -> void:
	if can_jump:
		if is_on_floor() and Input.is_action_pressed("space"):
			velocity.y = JUMP_VELOCITY
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	var input_dir := Input.get_vector("left", "right", "up", "down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
	
	
	if progress >= 1:
		progress = 0
		target.queue_free()
		$"../CPUParticles3D".emitting = true
		$"../CPUParticles3D2".emitting = false
		$"../../../..".beat()
	elif mesh_instance_3d != null:
		#mesh_instance_3d.scale = Vector3(1-progress,1-progress,1-progress)
		mesh_instance_3d.position.x = randf_range(-progress*0.1,progress*0.1)
		mesh_instance_3d.position.y = randf_range(-progress*0.1,progress*0.1)
		mesh_instance_3d.position.z = randf_range(-progress*0.1,progress*0.1)
	
	
	if !ray_cast_3d.is_colliding() or ray_cast_3d.get_collider() == null:
		progress = 0.0
		$"../CPUParticles3D2".emitting = false
		return
	
	if ray_cast_3d.get_collider().name == "Target" and Input.is_action_pressed("lmb"):
		progress += delta
		$"../CPUParticles3D2".emitting = true
	else:
		progress = 0.0
		$"../CPUParticles3D2".emitting = false
