extends CharacterBody3D

const SPEED = 7.0
const ACCELERATION = 15.0
const FRICTION = 10.0

@onready var mesh: MeshInstance3D = $Mesh

func _physics_process(delta: float) -> void:
	# Get input direction
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	var direction := Vector3(input_dir.x, 0, input_dir.y).normalized()

	if direction:
		# Accelerate towards the input direction
		velocity.x = move_toward(velocity.x, direction.x * SPEED, ACCELERATION * delta)
		velocity.z = move_toward(velocity.z, direction.z * SPEED, ACCELERATION * delta)

		# Rotate mesh to face movement direction
		mesh.rotation.y = lerp_angle(mesh.rotation.y, atan2(-direction.x, -direction.z), 10.0 * delta)
	else:
		# Apply friction when no input
		velocity.x = move_toward(velocity.x, 0, FRICTION * delta)
		velocity.z = move_toward(velocity.z, 0, FRICTION * delta)

	move_and_slide()
