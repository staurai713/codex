extends Resource
class_name InventoryItemDefinition

@export var item_id: StringName
@export var display_name: String = "Item"
@export_multiline var description: String = ""
@export var stack_limit: int = 1
@export var value: int = 0
@export var tags: Array[StringName] = []
