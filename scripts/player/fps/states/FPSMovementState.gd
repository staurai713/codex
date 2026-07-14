extends Resource
class_name FPSMovementState

@export var state_name: StringName = &"state"
@export var locomotion_speed_multiplier: float = 1.0
@export var allows_weapon_fire: bool = true
@export var allows_ads: bool = true
@export var camera_fov_bias: float = 0.0

func can_enter(_controller: Node) -> bool:
	return true

func enter(_controller: Node, _previous_state: StringName) -> void:
	pass

func exit(_controller: Node, _next_state: StringName) -> void:
	pass

func physics_update(_controller: Node, _delta: float) -> void:
	pass

func get_next_state(_controller: Node) -> StringName:
	return state_name
