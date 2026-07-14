extends Node
class_name MissionManager

signal mission_started(mission: MissionDefinition)
signal objective_updated(mission_id: StringName, objective_id: StringName, current_count: int, target_count: int)
signal mission_completed(mission: MissionDefinition)

@export var mission_folder: String = "res://resources/missions"

var missions: Dictionary = {}
var active_mission: MissionDefinition = null
var completed_missions: Array[StringName] = []

func _ready() -> void:
	load_missions()

func load_missions() -> void:
	missions.clear()
	var dir := DirAccess.open(mission_folder)
	if dir == null:
		return
	for file_name: String in dir.get_files():
		if file_name.ends_with(".tres") or file_name.ends_with(".res"):
			var resource := load(mission_folder.path_join(file_name))
			if resource is MissionDefinition:
				missions[resource.mission_id] = resource

func start_mission(mission_id: StringName) -> bool:
	var mission: MissionDefinition = missions.get(mission_id, null)
	if mission == null or not _prerequisites_met(mission):
		return false
	active_mission = mission
	mission_started.emit(mission)
	return true

func advance_objective(objective_id: StringName, amount: int = 1) -> void:
	if active_mission == null:
		return
	for objective: Dictionary in active_mission.objectives:
		if StringName(objective.get("id", &"")) == objective_id:
			objective["current_count"] = mini(int(objective.get("target_count", 1)), int(objective.get("current_count", 0)) + amount)
			objective_updated.emit(active_mission.mission_id, objective_id, int(objective["current_count"]), int(objective.get("target_count", 1)))
	if _is_active_mission_complete():
		completed_missions.append(active_mission.mission_id)
		mission_completed.emit(active_mission)
		active_mission = null

func _prerequisites_met(mission: MissionDefinition) -> bool:
	for prerequisite: StringName in mission.prerequisites:
		if not completed_missions.has(prerequisite):
			return false
	return true

func _is_active_mission_complete() -> bool:
	for objective: Dictionary in active_mission.objectives:
		if bool(objective.get("optional", false)):
			continue
		if int(objective.get("current_count", 0)) < int(objective.get("target_count", 1)):
			return false
	return true
