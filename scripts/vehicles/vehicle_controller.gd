extends VehicleBody3D
class_name VehicleController

signal entered(driver: Node)
signal exited(driver: Node)
signal damaged(amount: float)

@export var display_name: String = "Kestrel Sedan"
@export var fuel: float = 50.0
@export var max_fuel: float = 50.0
@export var health: float = 500.0
var driver: Node

func enter(new_driver: Node) -> void:
	driver = new_driver
	entered.emit(driver)

func exit() -> void:
	var old_driver := driver
	driver = null
	exited.emit(old_driver)

func apply_damage(amount: float) -> void:
	health = maxf(0.0, health - amount)
	damaged.emit(amount)

func _physics_process(delta: float) -> void:
	if driver == null:
		return
	engine_force = Input.get_axis("move_back", "move_forward") * 2200.0
	steering = Input.get_axis("move_right", "move_left") * 0.45
	fuel = maxf(0.0, fuel - absf(engine_force) * delta * 0.00001)
