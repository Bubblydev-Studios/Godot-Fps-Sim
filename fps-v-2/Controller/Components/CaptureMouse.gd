extends Node
class_name CaptureMouse

var mouse_input = false
var rot_input : float
var tilt_input: float
var fan:Vector2


@export var Mouse_Sens = 0.002
@export_category("Debug")
@export var debug:bool


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
func  _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		mouse_input = true
	else:
		mouse_input = false
	
	if mouse_input:
		rot_input = -event.relative.x * Mouse_Sens
		tilt_input = -event.relative.y * Mouse_Sens
		fan = Vector2(rot_input,tilt_input)
	if debug:
		print(fan)
