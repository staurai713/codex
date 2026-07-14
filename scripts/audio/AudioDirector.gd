class_name AudioDirector
extends Node

signal audio_event_requested(id: StringName, bus: StringName, position: Vector3)

var music_state: StringName = &"exploration"

func play_event(id: StringName, bus: StringName = &"SFX", position: Vector3 = Vector3.ZERO) -> void:
	audio_event_requested.emit(id, bus, position)

func set_music_state(id: StringName) -> void:
	music_state = id
	play_event(StringName("music_" + String(id)), &"Music")
