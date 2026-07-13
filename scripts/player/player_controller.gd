extends CharacterBody3D
class_name PlayerController

@export var walk_speed: float = 4.5
@export var run_speed: float = 7.0
@export var sprint_speed: float = 10.5
@export var jump_velocity: float = 5.2
@export var gravity: float = 18.0
@onready var health: HealthComponent = $HealthComponent
@onready var stamina: StaminaComponent = $StaminaComponent

func _ready() -> void:
	Game.register_player(self)
	WorldStreamer.set_focus(self)

func _physics_process(delta: float) -> void:
	var input := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var speed := run_speed
	if Input.is_action_pressed("sprint") and stamina.consume(20.0 * delta):
		speed = sprint_speed
	var direction := (transform.basis * Vector3(input.x, 0.0, input.y)).normalized()
	velocity.x = direction.x * speed
	velocity.z = direction.z * speed
	if not is_on_floor():
		velocity.y -= gravity * delta
	elif Input.is_action_just_pressed("jump"):
		velocity.y = jump_velocity
	move_and_slide()

func request_enter_vehicle(vehicle: Node) -> void:
	if vehicle.has_method("enter"):
		vehicle.enter(self)
