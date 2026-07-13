extends Node3D
class_name Weapon

signal fired(origin: Vector3, direction: Vector3)
signal reloaded(ammo_in_magazine: int)

@export var weapon_id: StringName = &"harbor_pistol"
@export var damage: float = 25.0
@export var magazine_size: int = 12
@export var reserve_ammo: int = 48
@export var recoil: float = 1.0
@export var spread_degrees: float = 1.5
var ammo_in_magazine: int = magazine_size

func fire(origin: Vector3, direction: Vector3) -> bool:
	if ammo_in_magazine <= 0:
		return false
	ammo_in_magazine -= 1
	fired.emit(origin, direction.normalized())
	return true

func reload() -> void:
	var needed := magazine_size - ammo_in_magazine
	var moved := mini(needed, reserve_ammo)
	ammo_in_magazine += moved
	reserve_ammo -= moved
	reloaded.emit(ammo_in_magazine)
