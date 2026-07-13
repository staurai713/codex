extends Node
class_name CrimeSystemManager

signal wanted_level_changed(level: int)
signal crime_reported(crime_type: StringName, heat: int, position: Vector3)

var wanted_level: int = 0
var evidence: Array[Dictionary] = []
var faction_reputation: Dictionary = {}

func report_crime(crime_type: StringName, heat: int, position: Vector3, witnessed: bool = true) -> void:
	if witnessed:
		wanted_level = clampi(wanted_level + heat, 0, 5)
		wanted_level_changed.emit(wanted_level)
	evidence.append({"type": crime_type, "heat": heat, "position": position, "time": Time.get_unix_time_from_system()})
	crime_reported.emit(crime_type, heat, position)

func clear_heat(amount: int) -> void:
	wanted_level = maxi(0, wanted_level - amount)
	wanted_level_changed.emit(wanted_level)

func adjust_faction(faction: StringName, delta: int) -> void:
	faction_reputation[faction] = int(faction_reputation.get(faction, 0)) + delta
