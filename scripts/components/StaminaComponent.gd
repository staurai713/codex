class_name StaminaComponent
extends Node

signal stamina_changed(current: float, maximum: float)
signal exhausted

@export var max_stamina: float = 120.0
@export var base_regen_per_second: float = 24.0
@export var exhausted_delay: float = 1.0
var current_stamina: float
var regen_multiplier: float = 1.0
var _delay_remaining: float = 0.0

func _ready() -> void:
	current_stamina = max_stamina
	stamina_changed.emit(current_stamina, max_stamina)

func _process(delta: float) -> void:
	if _delay_remaining > 0.0:
		_delay_remaining -= delta
		return
	current_stamina = minf(max_stamina, current_stamina + base_regen_per_second * regen_multiplier * delta)
	stamina_changed.emit(current_stamina, max_stamina)

func spend(amount: float, delay: float = 0.25) -> bool:
	if current_stamina < amount:
		exhausted.emit()
		return false
	current_stamina -= amount
	_delay_remaining = maxf(_delay_remaining, delay)
	stamina_changed.emit(current_stamina, max_stamina)
	return true
