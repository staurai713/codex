extends Resource
class_name MissionDefinition

@export var id: StringName
@export var title: String
@export_multiline var briefing: String
@export var category: StringName = &"story"
@export var objectives: Array[String] = []
@export var rewards: Dictionary = {}
@export var prerequisites: Array[StringName] = []
@export var time_limit_seconds: float = 0.0
