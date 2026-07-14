extends CharacterBody3D
class_name PoliceAI

signal suspect_spotted(suspect: Node)
signal response_state_changed(state: StringName)

@export var patrol_speed: float = 3.0
@export var pursuit_speed: float = 7.0
@export var investigation_radius: float = 32.0

var response_state: StringName = &"patrol"
var investigation_point: Vector3 = Vector3.ZERO
var suspect: Node = null

func _ready() -> void:
	CrimeSystem.crime_reported.connect(_on_crime_reported)
	CrimeSystem.heat_changed.connect(_on_heat_changed)

func _physics_process(_delta: float) -> void:
	match response_state:
		&"investigate":
			velocity = (investigation_point - global_position).normalized() * patrol_speed
		&"pursue":
			if suspect != null:
				velocity = (suspect.global_position - global_position).normalized() * pursuit_speed
		_:
			velocity = Vector3.ZERO
	move_and_slide()

func set_suspect(node: Node) -> void:
	suspect = node
	suspect_spotted.emit(suspect)
	_set_response_state(&"pursue")

func _on_crime_reported(_crime_type: StringName, _severity: int, position: Vector3) -> void:
	investigation_point = position
	_set_response_state(&"investigate")

func _on_heat_changed(heat_level: int) -> void:
	if heat_level >= 6 and GameManager.player != null:
		set_suspect(GameManager.player)

func _set_response_state(next_state: StringName) -> void:
	if response_state == next_state:
		return
	response_state = next_state
	response_state_changed.emit(response_state)
