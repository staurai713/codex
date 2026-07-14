class_name QuestManager
extends Node

signal quest_started(id: StringName)
signal quest_advanced(id: StringName, stage: int)
signal quest_completed(id: StringName, ending_tag: StringName)

var quest_state: Dictionary = {}
var faction_reputation: Dictionary = {}

func start_quest(id: StringName) -> void:
	quest_state[id] = {"stage": 0, "completed": false, "timed_until": 0.0}
	quest_started.emit(id)

func advance_quest(id: StringName, stage: int) -> void:
	if not quest_state.has(id): start_quest(id)
	quest_state[id]["stage"] = stage
	quest_advanced.emit(id, stage)

func complete_quest(id: StringName, ending_tag: StringName = &"default") -> void:
	if not quest_state.has(id): start_quest(id)
	quest_state[id]["completed"] = true
	quest_completed.emit(id, ending_tag)
