extends Node
class_name HealthComponent

signal died
signal damaged(amount: float)
signal healed(amount: float)

@export var max_health: float = 100.0
@export var regeneration_per_second: float = 2.0
var health: float = max_health

func _process(delta: float) -> void:
	if health > 0.0 and health < max_health:
		heal(regeneration_per_second * delta)

func apply_damage(amount: float) -> void:
	health = maxf(0.0, health - amount)
	damaged.emit(amount)
	if is_zero_approx(health):
		died.emit()

func heal(amount: float) -> void:
	var before := health
	health = minf(max_health, health + amount)
	healed.emit(health - before)
