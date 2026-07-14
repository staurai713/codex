class_name ProgressionComponent
extends Node

signal leveled_up(new_level: int)
signal attribute_changed(attribute: StringName, value: int)

@export var character_class: CharacterClassData
var level: int = 1
var echoes: int = 0
var attributes: Dictionary = {}
var unlocked_skills: Array[StringName] = []

func _ready() -> void:
	if character_class:
		level = character_class.starting_level
		attributes = character_class.attributes.duplicate(true)

func add_echoes(amount: int) -> void:
	echoes += amount

func level_attribute(attribute: StringName) -> bool:
	var cost := level * 100
	if echoes < cost:
		return false
	echoes -= cost
	level += 1
	attributes[attribute] = int(attributes.get(attribute, 8)) + 1
	attribute_changed.emit(attribute, attributes[attribute])
	leveled_up.emit(level)
	return true
