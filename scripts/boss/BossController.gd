class_name BossController
extends EnemyAIController

signal phase_changed(phase_index: int)
signal intro_started
signal defeated(reward_ids: Array[StringName])

@export var boss_name: String = "Seraph of the Hollow Star"
@export var phase_thresholds: Array[float] = [0.66, 0.33]
@export var weak_points: Array[NodePath] = []
@export var reward_ids: Array[StringName] = [&"hollow_star_cinder", &"veilstorm_art"]
@export var arena_barriers: Array[NodePath] = []
var phase_index: int = 0
var intro_played: bool = false

func begin_intro() -> void:
	intro_played = true
	intro_started.emit()
	for path in arena_barriers:
		var barrier := get_node_or_null(path)
		if barrier:
			barrier.set("visible", true)

func _physics_process(delta: float) -> void:
	if not intro_played:
		begin_intro()
	super._physics_process(delta)
	_update_phase()

func _update_phase() -> void:
	if health.max_health <= 0.0: return
	var ratio := health.current_health / health.max_health
	if phase_index < phase_thresholds.size() and ratio <= phase_thresholds[phase_index]:
		phase_index += 1
		aggression = minf(1.0, aggression + 0.18)
		phase_changed.emit(phase_index)

func _ready() -> void:
	super._ready()
	health.died.connect(func(_source: Node) -> void: defeated.emit(reward_ids))
