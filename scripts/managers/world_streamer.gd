extends Node
class_name WorldStreamerManager

signal cell_loaded(cell_id: StringName)
signal cell_unloaded(cell_id: StringName)

@export var stream_radius: float = 850.0
var focus: Node3D
var cell_definitions: Array[WorldCellDefinition] = []
var loaded_cells: Dictionary = {}

func set_focus(node: Node3D) -> void:
	focus = node

func register_cell(definition: WorldCellDefinition) -> void:
	cell_definitions.append(definition)

func _process(_delta: float) -> void:
	if focus == null:
		return
	for definition in cell_definitions:
		var should_load := focus.global_position.distance_to(definition.center) <= stream_radius + definition.radius
		if should_load and not loaded_cells.has(definition.cell_id):
			_load_cell(definition)
		elif not should_load and loaded_cells.has(definition.cell_id):
			_unload_cell(definition.cell_id)

func _load_cell(definition: WorldCellDefinition) -> void:
	var scene := definition.scene.instantiate() if definition.scene != null else Node3D.new()
	scene.name = String(definition.cell_id)
	get_tree().current_scene.add_child(scene)
	loaded_cells[definition.cell_id] = scene
	cell_loaded.emit(definition.cell_id)

func _unload_cell(cell_id: StringName) -> void:
	var scene: Node = loaded_cells[cell_id]
	loaded_cells.erase(cell_id)
	scene.queue_free()
	cell_unloaded.emit(cell_id)
