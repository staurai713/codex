extends Node
class_name GameManager

signal player_registered(player: Node)
signal game_paused_changed(is_paused: bool)
signal cash_changed(amount: int)

var player: Node = null
var cash: int = 250
var is_paused: bool = false

func register_player(new_player: Node) -> void:
	player = new_player
	player_registered.emit(player)

func set_paused(value: bool) -> void:
	is_paused = value
	get_tree().paused = value
	game_paused_changed.emit(is_paused)

func add_cash(amount: int) -> void:
	cash = max(0, cash + amount)
	cash_changed.emit(cash)

func get_save_data() -> Dictionary:
	return {"cash": cash}

func apply_save_data(data: Dictionary) -> void:
	cash = int(data.get("cash", cash))
	cash_changed.emit(cash)
