extends Area3D
class_name InteractableComponent

signal interaction_started(interactor: Node)
signal interaction_completed(interactor: Node)
signal interaction_cancelled(interactor: Node)

@export var prompt: String = "Interact"
@export var hold_seconds: float = 0.0
@export var enabled: bool = true

var _held: float = 0.0
var _active_interactor: Node = null

func begin_interaction(interactor: Node) -> void:
	if not enabled:
		return
	_active_interactor = interactor
	_held = 0.0
	interaction_started.emit(interactor)
	if hold_seconds <= 0.0:
		complete_interaction()

func tick_interaction(delta: float) -> void:
	if _active_interactor == null:
		return
	_held += delta
	if _held >= hold_seconds:
		complete_interaction()

func cancel_interaction() -> void:
	if _active_interactor != null:
		interaction_cancelled.emit(_active_interactor)
	_active_interactor = null
	_held = 0.0

func complete_interaction() -> void:
	if _active_interactor != null:
		interaction_completed.emit(_active_interactor)
	_active_interactor = null
	_held = 0.0

func get_prompt() -> String:
	return prompt
