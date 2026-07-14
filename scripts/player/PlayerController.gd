extends CharacterBody3D
class_name PlayerController

signal interacted(target: Node)
signal health_changed(current: float, maximum: float)

@export var walk_speed: float = 6.0
@export var sprint_speed: float = 9.0
@export var jump_velocity: float = 4.5
@export var max_health: float = 100.0

var health: float = max_health
var current_vehicle: Node = null

func _ready() -> void:
	GameManager.register_player(self)

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var direction := (transform.basis * Vector3(input_dir.x, 0.0, input_dir.y)).normalized()
	var speed := sprint_speed if Input.is_action_pressed("sprint") else walk_speed
	velocity.x = direction.x * speed
	velocity.z = direction.z * speed
	move_and_slide()
	WorldStreamingManager.update_focus(global_position)

func apply_damage(amount: float) -> void:
	health = clampf(health - amount, 0.0, max_health)
	health_changed.emit(health, max_health)
