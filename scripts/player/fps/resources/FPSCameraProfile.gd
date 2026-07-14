extends Resource
class_name FPSCameraProfile

@export_group("Look")
@export var mouse_sensitivity: float = 0.08
@export var controller_sensitivity: float = 140.0
@export var invert_y: bool = false
@export var smoothing: float = 18.0
@export var raw_mouse_input: bool = true
@export var min_pitch: float = -88.0
@export var max_pitch: float = 88.0

@export_group("FOV")
@export var base_fov: float = 75.0
@export var sprint_fov: float = 84.0
@export var ads_fov: float = 58.0
@export var fov_blend_speed: float = 9.0

@export_group("Procedural Motion")
@export var head_bob_amount: float = 0.045
@export var walk_bob_frequency: float = 8.0
@export var sprint_bob_frequency: float = 12.0
@export var idle_sway_amount: float = 0.01
@export var breathing_amount: float = 0.018
@export var lean_degrees: float = 7.0
@export var landing_shake: float = 0.18
@export var recoil_shake: float = 0.08
@export var damage_shake: float = 0.22
@export var explosion_shake: float = 0.45
