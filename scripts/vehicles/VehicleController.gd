extends VehicleBody3D
class_name VehicleController

signal entered(driver: Node)
signal exited(driver: Node)
signal durability_changed(current: float, maximum: float)

@export var definition: VehicleDefinition

var driver: Node = null
var durability: float = 100.0

func _ready() -> void:
	if definition != null:
		durability = definition.durability

func _physics_process(_delta: float) -> void:
	if driver == null or definition == null:
		engine_force = 0.0
		brake = 1.0
		return
	var throttle := Input.get_axis("move_back", "move_forward")
	var steering_input := Input.get_axis("move_right", "move_left")
	engine_force = throttle * definition.acceleration * 80.0
	brake = definition.braking if is_zero_approx(throttle) else 0.0
	steering = steering_input * definition.turn_speed * 0.1

func enter_vehicle(new_driver: Node) -> void:
	driver = new_driver
	entered.emit(driver)

func exit_vehicle() -> void:
	var old_driver := driver
	driver = null
	exited.emit(old_driver)

func apply_damage(amount: float) -> void:
	var maximum := definition.durability if definition != null else 100.0
	durability = clampf(durability - amount, 0.0, maximum)
	durability_changed.emit(durability, maximum)
