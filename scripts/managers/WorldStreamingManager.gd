extends Node
class_name WorldStreamingManager

signal district_loaded(district_id: StringName)
signal district_unloaded(district_id: StringName)
signal active_district_changed(district_id: StringName)

@export var district_resources: Array[WorldDistrictDefinition] = []
@export var cell_size: float = 256.0
@export var load_radius: int = 1

var active_grid: Vector2i = Vector2i.ZERO
var loaded_districts: Dictionary = {}

func update_focus(world_position: Vector3) -> void:
	var next_grid := Vector2i(floori(world_position.x / cell_size), floori(world_position.z / cell_size))
	if next_grid == active_grid and not loaded_districts.is_empty():
		return
	active_grid = next_grid
	_refresh_loaded_districts()

func _refresh_loaded_districts() -> void:
	var wanted: Dictionary = {}
	for district: WorldDistrictDefinition in district_resources:
		if abs(district.grid_position.x - active_grid.x) <= load_radius and abs(district.grid_position.y - active_grid.y) <= load_radius:
			wanted[district.district_id] = district
			if not loaded_districts.has(district.district_id):
				loaded_districts[district.district_id] = district
				district_loaded.emit(district.district_id)
	for district_id: StringName in loaded_districts.keys():
		if not wanted.has(district_id):
			loaded_districts.erase(district_id)
			district_unloaded.emit(district_id)
	active_district_changed.emit(get_active_district_id())

func get_active_district_id() -> StringName:
	for district: WorldDistrictDefinition in district_resources:
		if district.grid_position == active_grid:
			return district.district_id
	return &"wilderness"
