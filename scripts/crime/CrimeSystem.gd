extends Node
class_name CrimeSystem

signal crime_reported(crime_type: StringName, severity: int, position: Vector3)
signal heat_changed(heat_level: int)

var heat_level: int = 0
var reports: Array[Dictionary] = []

func report_crime(crime_type: StringName, severity: int, position: Vector3) -> void:
	var clamped_severity: int = clampi(severity, 1, 5)
	reports.append({"type": crime_type, "severity": clamped_severity, "position": position, "time": Time.get_unix_time_from_system()})
	heat_level = clampi(heat_level + clamped_severity, 0, 10)
	crime_reported.emit(crime_type, clamped_severity, position)
	heat_changed.emit(heat_level)

func cool_down(amount: int = 1) -> void:
	heat_level = clampi(heat_level - amount, 0, 10)
	heat_changed.emit(heat_level)

func get_save_data() -> Dictionary:
	return {"heat_level": heat_level, "reports": reports}

func apply_save_data(data: Dictionary) -> void:
	heat_level = int(data.get("heat_level", heat_level))
	reports = Array(data.get("reports", reports))
	heat_changed.emit(heat_level)
