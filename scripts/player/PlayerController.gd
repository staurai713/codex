extends CharacterBody3D
class_name PlayerController

signal movement_state_changed(previous: StringName, current: StringName)
signal footstep(surface: StringName, position: Vector3, speed: float)
signal jumped(position: Vector3)
signal landed(position: Vector3, impact_velocity: float, surface: StringName)
signal fall_damage(amount: float)
signal traversal_event(kind: StringName, position: Vector3)
signal interaction_prompt_changed(prompt: String)
signal interaction_completed(target: Node)
signal weapon_action_requested(action: StringName)
signal camera_impulse_requested(kind: StringName, amount: float)
signal health_changed(current: float, maximum: float)

@export var movement_profile: FPSMovementProfile
@export var camera_profile: FPSCameraProfile
@export var surface_profiles: Array[SurfaceProfile] = []
@export var max_health: float = 100.0
@export var interaction_distance: float = 3.0
@export var debug_enabled: bool = false
@export var weapon_controller_path: NodePath

@onready var head: Node3D = get_node_or_null("Head") as Node3D
@onready var camera: Camera3D = get_node_or_null("Head/CameraSpring/Camera3D") as Camera3D
@onready var standing_cast: ShapeCast3D = get_node_or_null("StandingCheck") as ShapeCast3D
@onready var interaction_ray: RayCast3D = get_node_or_null("Head/InteractionRay") as RayCast3D
@onready var animation_tree: AnimationTree = get_node_or_null("AnimationTree") as AnimationTree
@onready var weapon_controller: Node = get_node_or_null(weapon_controller_path)

var health: float
var current_state_name: StringName = &"idle"
var pitch: float = 0.0
var yaw_input: float = 0.0
var pitch_input: float = 0.0
var _desired_velocity: Vector3 = Vector3.ZERO
var _jump_buffer: float = 0.0
var _coyote: float = 0.0
var _was_on_floor: bool = false
var _fall_peak_velocity: float = 0.0
var _stance_height: float = 1.8
var _bob_time: float = 0.0
var _active_interactable: Node = null
var _surface_lookup: Dictionary = {}

func _ready() -> void:
	if movement_profile == null:
		movement_profile = FPSMovementProfile.new()
	if camera_profile == null:
		camera_profile = FPSCameraProfile.new()
	health = max_health
	_stance_height = movement_profile.standing_height
	for profile in surface_profiles:
		if profile != null:
			_surface_lookup[profile.surface_name] = profile
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	var game_manager := get_node_or_null("/root/GameManager")
	if game_manager != null and game_manager.has_method("register_player"):
		game_manager.call("register_player", self)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		var mouse_event := event as InputEventMouseMotion
		yaw_input -= mouse_event.relative.x * camera_profile.mouse_sensitivity
		pitch_input -= mouse_event.relative.y * camera_profile.mouse_sensitivity * (-1.0 if camera_profile.invert_y else 1.0)
	if event.is_action_pressed("fire"):
		weapon_action_requested.emit(&"fire")
	if event.is_action_pressed("aim"):
		weapon_action_requested.emit(&"ads_begin")
	if event.is_action_released("aim"):
		weapon_action_requested.emit(&"ads_end")
	if event.is_action_pressed("reload"):
		weapon_action_requested.emit(&"reload")

func _process(delta: float) -> void:
	_update_camera(delta)
	_update_interaction(delta)
	_update_animation_parameters()

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("jump"):
		_jump_buffer = movement_profile.jump_buffer_time
	_jump_buffer = maxf(_jump_buffer - delta, 0.0)
	_coyote = movement_profile.coyote_time if is_on_floor() else maxf(_coyote - delta, 0.0)
	var input_vector := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var wish_dir := (global_transform.basis * Vector3(input_vector.x, 0.0, input_vector.y)).normalized()
	var target_speed := _get_target_speed(input_vector)
	_desired_velocity = wish_dir * target_speed
	_apply_horizontal_motion(delta)
	_apply_vertical_motion(delta)
	_apply_special_motion(delta)
	move_and_slide()
	_push_rigid_bodies()
	_update_state(input_vector)
	_handle_landing()
	_was_on_floor = is_on_floor()

func _get_target_speed(input_vector: Vector2) -> float:
	if input_vector.length_squared() < 0.01:
		return 0.0
	if Input.is_action_pressed("crawl"):
		return movement_profile.crawl_speed
	if Input.is_action_pressed("crouch"):
		return movement_profile.crouch_speed
	if Input.is_action_pressed("sprint"):
		return movement_profile.sprint_speed * Input.get_action_strength("sprint")
	return movement_profile.run_speed

func _apply_horizontal_motion(delta: float) -> void:
	var control := 1.0 if is_on_floor() else movement_profile.air_control
	var accel := movement_profile.acceleration if _desired_velocity.length_squared() > 0.01 else movement_profile.deceleration
	velocity.x = move_toward(velocity.x, _desired_velocity.x, accel * control * delta)
	velocity.z = move_toward(velocity.z, _desired_velocity.z, accel * control * delta)
	var friction := movement_profile.ground_friction if is_on_floor() else movement_profile.air_friction
	if _desired_velocity.length_squared() < 0.01:
		velocity.x = move_toward(velocity.x, 0.0, friction * delta)
		velocity.z = move_toward(velocity.z, 0.0, friction * delta)
	if is_on_floor() and get_floor_angle() > deg_to_rad(movement_profile.max_slope_angle_degrees):
		velocity += get_floor_normal().slide(Vector3.DOWN) * movement_profile.slope_slide_acceleration * delta

func _apply_vertical_motion(delta: float) -> void:
	if is_on_floor():
		if velocity.y < 0.0:
			velocity.y = -0.1
		if _jump_buffer > 0.0 and _coyote > 0.0:
			velocity.y = movement_profile.jump_velocity
			_jump_buffer = 0.0
			_coyote = 0.0
			jumped.emit(global_position)
	else:
		velocity.y = maxf(velocity.y - movement_profile.gravity * delta, -movement_profile.terminal_velocity)
		_fall_peak_velocity = minf(_fall_peak_velocity, velocity.y)
		if Input.is_action_just_released("jump") and velocity.y > 0.0:
			velocity.y *= movement_profile.jump_cut_multiplier

func _apply_special_motion(delta: float) -> void:
	if Input.is_action_just_pressed("slide") and velocity.length() >= movement_profile.slide_enter_speed:
		current_state_name = &"slide"
		velocity += -global_transform.basis.z * movement_profile.slide_speed * delta
		traversal_event.emit(&"slide", global_position)
	if Input.is_action_just_pressed("vault"):
		_attempt_vault_or_mantle()

func _attempt_vault_or_mantle() -> void:
	var space := get_world_3d().direct_space_state
	var from := global_position + Vector3.UP * 1.0
	var to := from + -global_transform.basis.z * movement_profile.ledge_probe_distance
	var query := PhysicsRayQueryParameters3D.create(from, to)
	query.exclude = [get_rid()]
	var hit := space.intersect_ray(query)
	if hit.is_empty():
		return
	var kind: StringName = &"mantle" if (hit.position as Vector3).y > global_position.y + 0.8 else &"vault"
	current_state_name = kind
	traversal_event.emit(kind, hit.position)

func _update_state(input_vector: Vector2) -> void:
	var next: StringName = current_state_name
	if health <= 0.0:
		next = &"dead"
	elif not is_on_floor():
		next = &"jump" if velocity.y > 0.0 else &"fall"
	elif Input.is_action_pressed("swim"):
		next = &"swim"
	elif Input.is_action_pressed("climb"):
		next = &"climb"
	elif Input.is_action_pressed("slide"):
		next = &"slide"
	elif Input.is_action_pressed("crouch"):
		next = &"crouch"
	elif Input.is_action_pressed("sprint") and input_vector.length_squared() > 0.01:
		next = &"sprint"
	elif input_vector.length_squared() > 0.01:
		next = &"run"
	else:
		next = &"idle"
	if next != current_state_name:
		var previous := current_state_name
		current_state_name = next
		movement_state_changed.emit(previous, current_state_name)

func _handle_landing() -> void:
	if is_on_floor() and not _was_on_floor:
		var impact := absf(_fall_peak_velocity)
		landed.emit(global_position, impact, _get_surface_name())
		if impact >= movement_profile.hard_land_velocity:
			camera_impulse_requested.emit(&"landing", clampf(impact / movement_profile.fatal_fall_velocity, 0.0, 1.0))
		if impact >= movement_profile.fatal_fall_velocity:
			apply_damage((impact - movement_profile.fatal_fall_velocity) * 8.0)
		_fall_peak_velocity = 0.0

func _update_camera(delta: float) -> void:
	rotation_degrees.y += yaw_input
	pitch = clampf(pitch + pitch_input, camera_profile.min_pitch, camera_profile.max_pitch)
	yaw_input = 0.0
	pitch_input = 0.0
	if head != null:
		head.rotation_degrees.x = pitch
	if camera != null:
		var target_fov := camera_profile.sprint_fov if current_state_name == &"sprint" else camera_profile.base_fov
		if Input.is_action_pressed("aim"):
			target_fov = camera_profile.ads_fov
		camera.fov = lerpf(camera.fov, target_fov, 1.0 - exp(-camera_profile.fov_blend_speed * delta))
		_bob_time += delta * (camera_profile.sprint_bob_frequency if current_state_name == &"sprint" else camera_profile.walk_bob_frequency) * clampf(Vector2(velocity.x, velocity.z).length() / movement_profile.sprint_speed, 0.0, 1.0)
		camera.position.y = sin(_bob_time) * camera_profile.head_bob_amount + sin(Time.get_ticks_msec() * 0.001) * camera_profile.breathing_amount

func _update_interaction(delta: float) -> void:
	if interaction_ray == null:
		return
	interaction_ray.target_position = Vector3(0.0, 0.0, -interaction_distance)
	interaction_ray.force_raycast_update()
	var target := interaction_ray.get_collider() as Node
	if target != _active_interactable:
		_active_interactable = target
		interaction_prompt_changed.emit(_get_interaction_prompt(target))
	if target != null and target.has_method("begin_interaction") and Input.is_action_just_pressed("interact"):
		target.call("begin_interaction", self)
	if target != null and target.has_method("tick_interaction") and Input.is_action_pressed("interact"):
		target.call("tick_interaction", delta)
	if target != null and target.has_method("cancel_interaction") and Input.is_action_just_released("interact"):
		target.call("cancel_interaction")

func _get_interaction_prompt(target: Node) -> String:
	if target != null and target.has_method("get_prompt"):
		return str(target.call("get_prompt"))
	return ""

func _update_animation_parameters() -> void:
	if animation_tree == null:
		return
	animation_tree.set("parameters/locomotion/blend_position", Vector2(velocity.x, velocity.z).length())
	animation_tree.set("parameters/state/request", current_state_name)

func _push_rigid_bodies() -> void:
	for i in get_slide_collision_count():
		var collision := get_slide_collision(i)
		var body := collision.get_collider() as RigidBody3D
		if body != null:
			body.apply_central_impulse(-collision.get_normal() * movement_profile.rigid_body_push_force)

func _get_surface_name() -> StringName:
	for i in get_slide_collision_count():
		var collision := get_slide_collision(i)
		var collider := collision.get_collider() as Object
		if collider != null and collider.has_meta("surface"):
			return StringName(str(collider.get_meta("surface")))
	return &"concrete"

func apply_damage(amount: float) -> void:
	health = clampf(health - amount, 0.0, max_health)
	health_changed.emit(health, max_health)
	fall_damage.emit(amount)
	if health <= 0.0:
		movement_state_changed.emit(current_state_name, &"dead")
		current_state_name = &"dead"

func request_enter_vehicle(vehicle: Node) -> void:
	if vehicle.has_method("enter"):
		vehicle.call("enter", self)
