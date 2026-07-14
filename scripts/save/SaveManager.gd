class_name SaveManager
extends Node

signal saved(slot: int)
signal loaded(slot: int)

const SAVE_PREFIX := "user://asterfall_slot_"

func save_game(slot: int, payload: Dictionary) -> void:
	var file := FileAccess.open(SAVE_PREFIX + str(slot) + ".json", FileAccess.WRITE)
	file.store_string(JSON.stringify(payload))
	saved.emit(slot)

func load_game(slot: int) -> Dictionary:
	var path := SAVE_PREFIX + str(slot) + ".json"
	if not FileAccess.file_exists(path): return {}
	var file := FileAccess.open(path, FileAccess.READ)
	var data = JSON.parse_string(file.get_as_text())
	loaded.emit(slot)
	return data if data is Dictionary else {}
