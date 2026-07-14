class_name CharacterClassData
extends Resource

@export var id: StringName
@export var display_name: String
@export var description: String
@export var starting_level: int = 1
@export var attributes: Dictionary = {"vigor": 10, "endurance": 10, "strength": 10, "dexterity": 10, "will": 10, "faith": 10, "fortune": 10}
@export var starting_items: Array[StringName] = []
@export var skill_tree_roots: Array[StringName] = []
