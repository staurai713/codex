class_name EnemyAIController
extends CharacterBody3D

enum State { PATROL, GUARD, SEARCH, CHASE, FLANK, RETREAT, DEFEND, USE_ABILITY, STAGGERED, DEAD }

@export var archetype: StringName = &"melee"
@export var patrol_points: Array[NodePath] = []
@export var detection_radius: float = 18.0
@export var attack_radius: float = 2.4
@export var aggression: float = 0.6
@export var move_speed: float = 3.5
@onready var navigation_agent: NavigationAgent3D = $NavigationAgent3D
@onready var health: HealthComponent = $HealthComponent
@onready var poise: PoiseComponent = $PoiseComponent
var state: State = State.GUARD
var target: Node3D
var group_allies: Array[EnemyAIController] = []

func _ready() -> void:
	add_to_group("lock_on_targets")
	health.died.connect(func(_source: Node) -> void: state = State.DEAD; queue_free())
	poise.staggered.connect(func(_i: float) -> void: state = State.STAGGERED)

func _physics_process(_delta: float) -> void:
	_acquire_target()
	match state:
		State.PATROL, State.GUARD: _patrol_or_guard()
		State.SEARCH: _search()
		State.CHASE, State.FLANK: _chase_or_flank()
		State.RETREAT: _retreat()
		State.DEFEND: velocity = Vector3.ZERO
		State.USE_ABILITY: _use_ability()
		State.STAGGERED: velocity = Vector3.ZERO
		State.DEAD: return
	move_and_slide()

func _acquire_target() -> void:
	var players := get_tree().get_nodes_in_group("player")
	if players.is_empty(): return
	var candidate := players[0] as Node3D
	if candidate and global_position.distance_to(candidate.global_position) <= detection_radius:
		target = candidate
		state = State.CHASE

func _patrol_or_guard() -> void:
	velocity = Vector3.ZERO

func _search() -> void:
	velocity *= 0.8

func _chase_or_flank() -> void:
	if target == null: state = State.SEARCH; return
	navigation_agent.target_position = target.global_position
	var next := navigation_agent.get_next_path_position()
	velocity = global_position.direction_to(next) * move_speed
	if global_position.distance_to(target.global_position) <= attack_radius:
		state = State.USE_ABILITY

func _retreat() -> void:
	if target:
		velocity = target.global_position.direction_to(global_position) * move_speed

func _use_ability() -> void:
	state = State.CHASE if randf() < aggression else State.DEFEND
