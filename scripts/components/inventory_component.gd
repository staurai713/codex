extends Node
class_name InventoryComponent

signal item_added(item_id: StringName, count: int)
signal item_removed(item_id: StringName, count: int)

var items: Dictionary = {}
var weapon_slots: Array[StringName] = []

func add_item(item_id: StringName, count: int = 1) -> void:
	items[item_id] = int(items.get(item_id, 0)) + count
	item_added.emit(item_id, count)

func remove_item(item_id: StringName, count: int = 1) -> bool:
	if int(items.get(item_id, 0)) < count:
		return false
	items[item_id] -= count
	item_removed.emit(item_id, count)
	return true
