extends Resource
class_name FPSMovementProfile

@export_group("Ground Movement")
@export var walk_speed: float = 3.8
@export var run_speed: float = 5.8
@export var sprint_speed: float = 8.4
@export var crawl_speed: float = 1.35
@export var crouch_speed: float = 2.2
@export var acceleration: float = 28.0
@export var deceleration: float = 34.0
@export var ground_friction: float = 11.0
@export var air_friction: float = 1.5
@export var air_control: float = 0.38
@export var slope_slide_acceleration: float = 7.0
@export var max_slope_angle_degrees: float = 46.0

@export_group("Jumping / Falling")
@export var jump_velocity: float = 5.4
@export var jump_cut_multiplier: float = 0.45
@export var gravity: float = 19.6
@export var terminal_velocity: float = 55.0
@export var jump_buffer_time: float = 0.14
@export var coyote_time: float = 0.12
@export var hard_land_velocity: float = 13.0
@export var fatal_fall_velocity: float = 28.0

@export_group("Stance")
@export var standing_height: float = 1.8
@export var crouch_height: float = 1.15
@export var crawl_height: float = 0.72
@export var stance_blend_speed: float = 10.0
@export var crouch_toggle: bool = true

@export_group("Steps / Platforms")
@export var step_height: float = 0.42
@export var step_down_distance: float = 0.55
@export var moving_platform_influence: float = 1.0
@export var rigid_body_push_force: float = 2.5

@export_group("Parkour")
@export var slide_enter_speed: float = 6.2
@export var slide_speed: float = 9.5
@export var slide_duration: float = 0.75
@export var vault_duration: float = 0.38
@export var mantle_duration: float = 0.65
@export var ledge_probe_distance: float = 1.2
@export var climb_speed: float = 2.7
@export var ladder_speed: float = 2.4
@export var zipline_speed: float = 12.0

@export_group("Water")
@export var swim_speed: float = 4.2
@export var dive_speed: float = 3.4
@export var buoyancy: float = 13.0
@export var water_drag: float = 5.5
