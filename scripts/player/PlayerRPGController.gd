class_name PlayerRPGController
extends CharacterBody3D

signal lock_target_changed(target: Node3D)
signal stance_changed(two_handed: bool, shield_up: bool)
signal action_started(action: CombatTypes.AttackKind)

@export var walk_speed: float = 2.8
@export var run_speed: float = 5.2
@export var sprint_speed: float = 7.4
@export var roll_impulse: float = 8.0
@export var jump_velocity: float = 4.8
@export var gravity: float = 18.0
@export var equipped_weapon: WeaponData
@onready var stamina: StaminaComponent = $StaminaComponent
@onready var health: HealthComponent = $HealthComponent
@onready var poise: PoiseComponent = $PoiseComponent
@onready var animation_tree: AnimationTree = $AnimationTree

var locked_target: Node3D
var two_handed: bool = false
var shield_up: bool = false
var swimming: bool = false
var climbing_ladder: bool = false
var crouching: bool = false
var _combo_index: int = 0

func _physics_process(delta: float) -> void:
	_handle_lock_on()
	_handle_stances()
	_handle_actions()
	_move_character(delta)

func _move_character(delta: float) -> void:
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var basis := global_transform.basis
	var direction := (basis.x * input_dir.x + basis.z * input_dir.y).normalized()
	var speed := walk_speed
	if Input.is_action_pressed("sprint") and stamina.spend(10.0 * delta, 0.05):
		speed = sprint_speed
	elif input_dir.length() > 0.5:
		speed = run_speed
	if crouching:
		speed *= 0.45
	velocity.x = direction.x * speed
	velocity.z = direction.z * speed
	if climbing_ladder or swimming:
		velocity.y = Input.get_axis("crouch", "jump") * walk_speed
	elif not is_on_floor():
		velocity.y -= gravity * delta
	elif Input.is_action_just_pressed("jump") and stamina.spend(18.0):
		velocity.y = jump_velocity
	move_and_slide()

func _handle_actions() -> void:
	if Input.is_action_just_pressed("dodge") and stamina.spend(24.0):
		velocity += -global_transform.basis.z * roll_impulse
		action_started.emit(CombatTypes.AttackKind.ROLLING)
	if Input.is_action_just_pressed("light_attack"):
		_attack(CombatTypes.AttackKind.LIGHT, equipped_weapon.stamina_light if equipped_weapon else 14.0)
	if Input.is_action_just_pressed("heavy_attack"):
		_attack(CombatTypes.AttackKind.HEAVY, equipped_weapon.stamina_heavy if equipped_weapon else 28.0)
	if Input.is_action_just_pressed("weapon_art"):
		_attack(CombatTypes.AttackKind.WEAPON_ART, 34.0)
	if Input.is_action_just_pressed("cast_spell"):
		_attack(CombatTypes.AttackKind.SPELL, 30.0)

func _attack(kind: CombatTypes.AttackKind, cost: float) -> void:
	if not stamina.spend(cost):
		return
	_combo_index = (_combo_index + 1) % max(1, equipped_weapon.combo_chain.size() if equipped_weapon else 1)
	action_started.emit(kind)

func _handle_stances() -> void:
	if Input.is_action_just_pressed("two_hand"):
		two_handed = not two_handed
	shield_up = Input.is_action_pressed("block") and not two_handed and stamina.current_stamina > 0.0
	crouching = Input.is_action_pressed("crouch")
	stance_changed.emit(two_handed, shield_up)

func _handle_lock_on() -> void:
	if Input.is_action_just_pressed("lock_on"):
		locked_target = null if locked_target else _find_best_target(false)
		lock_target_changed.emit(locked_target)
	if locked_target and (Input.is_action_just_pressed("target_left") or Input.is_action_just_pressed("target_right")):
		locked_target = _find_best_target(true)
		lock_target_changed.emit(locked_target)

func _find_best_target(_switching: bool) -> Node3D:
	var enemies := get_tree().get_nodes_in_group("lock_on_targets")
	var best: Node3D
	var best_score := INF
	for node in enemies:
		if node is Node3D:
			var distance := global_position.distance_to(node.global_position)
			if distance < best_score:
				best_score = distance
				best = node
	return best
