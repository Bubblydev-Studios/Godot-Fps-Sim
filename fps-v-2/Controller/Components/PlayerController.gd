extends CharacterBody3D
class_name PlayerController

@export var Cam: Camera3D

const SPEED = 5.0
const JUMP_VELOCITY = 4.5

func _physics_process(delta: float) -> void:
	# Gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Exit game
	if Input.is_action_just_pressed("Exit"):
		get_tree().quit()

	# Jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Input
	var input_dir := Input.get_vector("left", "right", "up", "down")

	# --- CAMERA RELATIVE MOVEMENT (FIXED) ---
	# Get camera Y rotation only (ignore up/down tilt)
	var cam_y := Cam.global_transform.basis.get_euler().y

	# Build flat forward/right vectors
	var forward := -Vector3.FORWARD.rotated(Vector3.UP, cam_y)
	var right := Vector3.RIGHT.rotated(Vector3.UP, cam_y)

	# Final movement direction
	var direction: Vector3 = (right * input_dir.x + forward * input_dir.y).normalized()

	# Movement
	if direction != Vector3.ZERO:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
