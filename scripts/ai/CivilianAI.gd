extends CharacterBody3D
class_name CivilianAI

signal state_changed(state: StringName)

@export var schedule: NPCScheduleDefinition
@export var wander_speed: float = 2.0
@export var flee_speed: float = 5.5
@export var courage: float = 0.25

var state: StringName = &"idle"
var threat_position: Vector3 = Vector3.ZERO

func _ready() -> void:
	CrimeSystem.crime_reported.connect(_on_crime_reported)

func _physics_process(_delta: float) -> void:
	match state:
		&"flee":
			var away := (global_position - threat_position).normalized()
			velocity = away * flee_speed
		&"wander":
			velocity = Vector3.FORWARD.rotated(Vector3.UP, sin(Time.get_ticks_msec() * 0.001)) * wander_speed
		_:
			velocity = Vector3.ZERO
	move_and_slide()

func set_state(next_state: StringName) -> void:
	if state == next_state:
		return
	state = next_state
	state_changed.emit(state)

func _on_crime_reported(_crime_type: StringName, severity: int, position: Vector3) -> void:
	if severity >= 2 and randf() > courage:
		threat_position = position
		set_state(&"flee")
