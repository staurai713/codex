class_name GameDirector
extends Node

signal run_state_changed(paused: bool)
signal player_registered(player: Node3D)

var player: Node3D
var global_flags: Dictionary = {}

func register_player(node: Node3D) -> void:
	player = node
	player.add_to_group("player")
	player_registered.emit(player)

func set_flag(id: StringName, value: Variant = true) -> void:
	global_flags[id] = value

func pause_game(paused: bool) -> void:
	get_tree().paused = paused
	run_state_changed.emit(paused)
