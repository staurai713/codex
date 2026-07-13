extends Node
class_name StaminaComponent

@export var max_stamina: float = 100.0
@export var recovery_per_second: float = 18.0
var stamina: float = max_stamina

func consume(amount: float) -> bool:
	if stamina < amount:
		return false
	stamina -= amount
	return true

func _process(delta: float) -> void:
	stamina = minf(max_stamina, stamina + recovery_per_second * delta)
