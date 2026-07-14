class_name RPGHud
extends Control

@export var player_path: NodePath
@onready var boss_bar: ProgressBar = %BossHealthBar
@onready var stamina_bar: ProgressBar = %StaminaBar
@onready var health_bar: ProgressBar = %HealthBar
@onready var quest_log: RichTextLabel = %QuestLog

func bind_player(player: Node) -> void:
	var health := player.get_node_or_null("HealthComponent") as HealthComponent
	var stamina := player.get_node_or_null("StaminaComponent") as StaminaComponent
	if health:
		health.health_changed.connect(func(current: float, maximum: float) -> void: health_bar.max_value = maximum; health_bar.value = current)
	if stamina:
		stamina.stamina_changed.connect(func(current: float, maximum: float) -> void: stamina_bar.max_value = maximum; stamina_bar.value = current)

func show_boss(name: String, current: float, maximum: float) -> void:
	boss_bar.visible = true
	boss_bar.tooltip_text = name
	boss_bar.max_value = maximum
	boss_bar.value = current

func update_quest_line(text: String) -> void:
	quest_log.text = text
