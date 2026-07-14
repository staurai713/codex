extends Resource
class_name MissionDefinition

@export var mission_id: StringName
@export var title: String = "Untitled Mission"
@export_multiline var briefing: String = ""
@export var faction_id: StringName
@export var district_id: StringName
@export var prerequisites: Array[StringName] = []
@export var objectives: Array[Dictionary] = []
@export var reward_cash: int = 0
@export var reward_reputation: int = 0
