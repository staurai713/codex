extends Node
class_name AIBrain

enum State { IDLE, PATROL, INVESTIGATE, CHASE, FLEE, COVER, ARREST }

signal state_changed(state: State)

@export var faction: StringName = &"civilian"
@export var patrol_points: Array[Vector3] = []
var state: State = State.IDLE
var target: Node3D

func set_state(next_state: State) -> void:
	if state == next_state:
		return
	state = next_state
	state_changed.emit(state)

func observe_crime(position: Vector3) -> void:
	if faction == &"civilian":
		set_state(State.FLEE)
		CrimeSystem.report_crime(&"witness_report", 1, position, true)
	elif faction == &"police":
		set_state(State.CHASE)
