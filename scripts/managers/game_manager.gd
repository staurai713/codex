extends Node
class_name GameManager

signal player_registered(player: Node)
signal notification_requested(message: String, kind: String)

var player: Node = null
var world_time: float = 8.0
var weather: StringName = &"clear"

func register_player(new_player: Node) -> void:
	player = new_player
	player_registered.emit(player)

func notify(message: String, kind: String = "info") -> void:
	notification_requested.emit(message, kind)

func advance_time(delta: float) -> void:
	world_time = fmod(world_time + delta / 240.0, 24.0)
