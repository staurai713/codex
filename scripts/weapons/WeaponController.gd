extends Node3D
class_name WeaponController

signal fired(ammo_remaining: int)
signal reloaded(ammo_remaining: int)
signal empty_trigger_pulled

@export var definition: WeaponDefinition

var ammo_in_magazine: int = 0
var _cooldown: float = 0.0
var _is_reloading: bool = false

func _ready() -> void:
	ammo_in_magazine = definition.magazine_size if definition != null else 0

func _process(delta: float) -> void:
	_cooldown = maxf(0.0, _cooldown - delta)
	if Input.is_action_pressed("fire"):
		try_fire()
	if Input.is_action_just_pressed("reload"):
		reload()

func try_fire() -> bool:
	if definition == null or _cooldown > 0.0 or _is_reloading:
		return false
	if ammo_in_magazine <= 0:
		empty_trigger_pulled.emit()
		return false
	ammo_in_magazine -= 1
	_cooldown = 1.0 / definition.fire_rate_per_second
	CrimeSystem.report_crime(&"weapon_discharge", definition.heat_on_fire, global_position)
	fired.emit(ammo_in_magazine)
	return true

func reload() -> void:
	if definition == null or _is_reloading:
		return
	_is_reloading = true
	await get_tree().create_timer(definition.reload_seconds).timeout
	ammo_in_magazine = definition.magazine_size
	_is_reloading = false
	reloaded.emit(ammo_in_magazine)
