extends Node3D
class_name CameraController

@export_category("Camera Settings")
@export_range(-90, 0) var Tilt_Lower_limit: float = -89.9
@export_range(0, 90) var Tilt_Upper_limit: float = 89.9

@export_category("References")
@export var Player_Controller: PlayerController
@export var Camera_Capture: CaptureMouse

@export_category("Debug")
@export var debug: bool = false

var rot_x: float = 0.0


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		
		var input = Camera_Capture.fan
		
		# ✅ Rotate player left/right (Y axis)
		if Player_Controller:
			Player_Controller.rotation.y += input.x
		
		# ✅ Rotate camera up/down (X axis)
		rot_x += input.y
		rot_x = clampf(rot_x, deg_to_rad(Tilt_Lower_limit), deg_to_rad(Tilt_Upper_limit))
		
		rotation.x = rot_x

	
	
	
	if Input.is_action_just_pressed("toggle_cursor"):
		Input.mouse_mode = (
			Input.MOUSE_MODE_VISIBLE
			if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED
			else Input.MOUSE_MODE_CAPTURED
		)
