extends Node
class_name MissionDirectorManager

signal mission_started(id: StringName)
signal mission_completed(id: StringName)
signal objective_updated(id: StringName, objective_index: int)

var active_missions: Dictionary = {}
var completed_missions: Array[StringName] = []

func start_mission(definition: MissionDefinition) -> bool:
	if definition == null or active_missions.has(definition.id) or completed_missions.has(definition.id):
		return false
	active_missions[definition.id] = {"definition": definition, "objective": 0}
	mission_started.emit(definition.id)
	return true

func advance_objective(id: StringName) -> void:
	if not active_missions.has(id):
		return
	var state: Dictionary = active_missions[id]
	state["objective"] = int(state["objective"]) + 1
	var definition: MissionDefinition = state["definition"]
	if int(state["objective"]) >= definition.objectives.size():
		active_missions.erase(id)
		completed_missions.append(id)
		mission_completed.emit(id)
	else:
		objective_updated.emit(id, int(state["objective"]))
