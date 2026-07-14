class_name WorldDirector
extends Node

signal region_loaded(id: StringName)
signal weather_changed(id: StringName)
signal time_changed(hour: float)

@export var day_length_seconds: float = 1800.0
var current_hour: float = 21.0
var active_regions: Dictionary = {}
var weather: StringName = &"black_rain"

func _process(delta: float) -> void:
	current_hour = fmod(current_hour + delta / day_length_seconds * 24.0, 24.0)
	time_changed.emit(current_hour)

func stream_region(id: StringName, scene: PackedScene) -> Node:
	if active_regions.has(id): return active_regions[id]
	var instance := scene.instantiate()
	add_child(instance)
	active_regions[id] = instance
	region_loaded.emit(id)
	return instance

func set_weather(id: StringName) -> void:
	weather = id
	weather_changed.emit(id)
