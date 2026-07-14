class_name PoiseComponent
extends Node

signal staggered(intensity: float)

@export var max_poise: float = 60.0
@export var recovery_per_second: float = 12.0
var current_poise: float
var hyper_armor: bool = false

func _ready() -> void:
	current_poise = max_poise

func _process(delta: float) -> void:
	current_poise = minf(max_poise, current_poise + recovery_per_second * delta)

func absorb_poise_damage(amount: float) -> void:
	if hyper_armor:
		amount *= 0.35
	current_poise -= amount
	if current_poise <= 0.0:
		current_poise = max_poise * 0.5
		staggered.emit(amount)
