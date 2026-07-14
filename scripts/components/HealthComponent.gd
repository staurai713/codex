class_name HealthComponent
extends Node

signal died(source: Node)
signal health_changed(current: float, maximum: float)
signal status_applied(status: CombatTypes.StatusType, power: float, duration: float)

@export var max_health: float = 100.0
@export var resistances: Dictionary = {}
var current_health: float
var statuses: Dictionary = {}

func _ready() -> void:
	current_health = max_health
	health_changed.emit(current_health, max_health)

func apply_damage(amount: float, damage_type: CombatTypes.DamageType, source: Node = null) -> void:
	var resistance: float = float(resistances.get(damage_type, 0.0))
	current_health = maxf(0.0, current_health - amount * (1.0 - resistance))
	health_changed.emit(current_health, max_health)
	if current_health <= 0.0:
		died.emit(source)

func heal(amount: float) -> void:
	current_health = minf(max_health, current_health + amount)
	health_changed.emit(current_health, max_health)

func apply_status(status: CombatTypes.StatusType, power: float, duration: float) -> void:
	statuses[status] = {"power": power, "remaining": duration}
	status_applied.emit(status, power, duration)
