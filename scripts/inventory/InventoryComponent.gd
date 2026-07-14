class_name InventoryComponent
extends Node

signal item_added(id: StringName, amount: int)
signal equipment_changed(slot: StringName, item_id: StringName)

@export var max_quick_slots: int = 6
var items: Dictionary = {}
var equipment: Dictionary = {"right_hand": &"", "left_hand": &"", "armor": &"", "rings": [], "accessory": &""}
var quick_slots: Array[StringName] = []

func add_item(id: StringName, amount: int = 1) -> void:
	items[id] = int(items.get(id, 0)) + amount
	item_added.emit(id, amount)

func equip(slot: StringName, item_id: StringName) -> void:
	equipment[slot] = item_id
	equipment_changed.emit(slot, item_id)

func sort_items() -> Array[StringName]:
	var keys: Array[StringName] = []
	for key in items.keys(): keys.append(key)
	keys.sort()
	return keys
