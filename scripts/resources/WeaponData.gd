class_name WeaponData
extends Resource

@export var id: StringName
@export var display_name: String = "Unnamed Weapon"
@export var light_damage: float = 42.0
@export var heavy_damage: float = 78.0
@export var poise_damage: float = 18.0
@export var stamina_light: float = 14.0
@export var stamina_heavy: float = 28.0
@export var block_stability: float = 0.45
@export var perfect_block_window: float = 0.16
@export var parry_window: float = 0.12
@export var combo_chain: Array[StringName] = [&"light_1", &"light_2", &"heavy_finisher"]
@export var weapon_art: StringName = &"ember_vow"
@export var two_hand_multiplier: float = 1.25
@export var scaling: Dictionary = {"strength": 0.7, "dexterity": 0.25, "will": 0.0}
