extends Resource
class_name WorldCellDefinition

@export var cell_id: StringName
@export var display_name: String
@export var center: Vector3
@export var radius: float = 500.0
@export var tags: Array[StringName] = []
@export var scene: PackedScene
