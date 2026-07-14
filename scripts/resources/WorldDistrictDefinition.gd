extends Resource
class_name WorldDistrictDefinition

@export var district_id: StringName
@export var display_name: String = "District"
@export var grid_position: Vector2i = Vector2i.ZERO
@export var scene_path: String = ""
@export var faction_influence: Dictionary = {}
@export var ambient_heat: int = 0
