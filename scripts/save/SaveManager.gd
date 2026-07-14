extends Node
class_name SaveManager

signal saved(path: String)
signal loaded(path: String)

const SAVE_PATH: String = "user://emberwake_save.json"

func save_game(path: String = SAVE_PATH) -> Error:
	var data := {
		"version": 1,
		"game": GameManager.get_save_data(),
		"crime": CrimeSystem.get_save_data()
	}
	var file := FileAccess.open(path, FileAccess.WRITE)
	if file == null:
		return FileAccess.get_open_error()
	file.store_string(JSON.stringify(data, "\t"))
	saved.emit(path)
	return OK

func load_game(path: String = SAVE_PATH) -> Error:
	if not FileAccess.file_exists(path):
		return ERR_FILE_NOT_FOUND
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		return FileAccess.get_open_error()
	var parsed: Variant = JSON.parse_string(file.get_as_text())
	if not (parsed is Dictionary):
		return ERR_PARSE_ERROR
	GameManager.apply_save_data(parsed.get("game", {}))
	CrimeSystem.apply_save_data(parsed.get("crime", {}))
	loaded.emit(path)
	return OK
