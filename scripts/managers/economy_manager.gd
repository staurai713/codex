extends Node
class_name EconomyManager

signal money_changed(balance: int)
signal property_purchased(property_id: StringName)

var balance: int = 350
var owned_properties: Array[StringName] = []

func can_afford(cost: int) -> bool:
	return balance >= cost

func spend(cost: int) -> bool:
	if not can_afford(cost):
		return false
	balance -= cost
	money_changed.emit(balance)
	return true

func earn(amount: int) -> void:
	balance += amount
	money_changed.emit(balance)

func buy_property(property_id: StringName, cost: int) -> bool:
	if property_id in owned_properties or not spend(cost):
		return false
	owned_properties.append(property_id)
	property_purchased.emit(property_id)
	return true
