extends Resource
class_name ShopDefinition

@export var shop_id: StringName
@export var display_name: String = "Shop"
@export var district_id: StringName
@export var stock_item_ids: Array[StringName] = []
@export var markup: float = 1.0
@export var open_hour: int = 8
@export var close_hour: int = 22
