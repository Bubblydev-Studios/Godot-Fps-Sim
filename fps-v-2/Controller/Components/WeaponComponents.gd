extends Node3D
class_name WeaponComponent

@export var Camera: Camera3D
@export var current_weapon: int = 0 
@export var Weapon_Model_Pearent:Node3D = self
@export var Weapons: Array[Weapon] = []
var current_Ammo: int


@export_category("Debug")
@export var debug: bool = false

var ccr: Weapon
var current_weapon_model: Node3D


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Swap_weapon1"):
		increase_weapon_index()
		spwan_weapon_model(current_weapon)

func _ready() -> void:
	spwan_weapon_model(current_weapon)


func increase_weapon_index():
	if current_weapon >= Weapons.size() - 1 :
		current_weapon = 0
	else:
		current_weapon += 1
	
	if debug:
		print(Weapons.size())


func spwan_weapon_model(index:int):
	ccr = Weapons[index]
	if current_weapon_model:
		current_weapon_model.queue_free()
	if ccr.weapon_Scene:
		current_weapon_model = ccr.weapon_Scene.instantiate()
		Weapon_Model_Pearent.add_child(current_weapon_model)
		current_weapon_model.position += ccr.Weapon_Offset
		current_Ammo = ccr.max_ammo

func Get_Current_Weapon():
	return Weapons[current_weapon]

#func Peform_HitScan() -> void:
	






func IsEmpty() -> bool:
	if current_Ammo <= 0:
		return true
	else:
		return false


func Shoot():
	if !IsEmpty():
		print("Shot")
		current_Ammo -= 1




func Reload():
	var bit = Get_Current_Weapon()
	if IsEmpty() and bit:
		current_Ammo = bit.max_ammo
