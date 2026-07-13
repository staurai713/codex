extends CanvasLayer
class_name HUD

@onready var wanted_label: Label = %WantedLabel
@onready var money_label: Label = %MoneyLabel
@onready var notification_label: Label = %NotificationLabel

func _ready() -> void:
	CrimeSystem.wanted_level_changed.connect(_on_wanted_level_changed)
	Economy.money_changed.connect(_on_money_changed)
	Game.notification_requested.connect(_on_notification)
	_on_wanted_level_changed(CrimeSystem.wanted_level)
	_on_money_changed(Economy.balance)

func _on_wanted_level_changed(level: int) -> void:
	wanted_label.text = "Heat: %s" % "★".repeat(level)

func _on_money_changed(balance: int) -> void:
	money_label.text = "$%d" % balance

func _on_notification(message: String, _kind: String) -> void:
	notification_label.text = message
