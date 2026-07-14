extends CanvasLayer
class_name FPSDebugOverlay

@export var controller_path: NodePath
@onready var _label: Label = Label.new()
var controller: Node = null

func _ready() -> void:
	add_child(_label)
	_label.position = Vector2(16.0, 16.0)
	_label.add_theme_font_size_override("font_size", 14)
	if controller_path != NodePath():
		controller = get_node_or_null(controller_path)

func _process(_delta: float) -> void:
	if controller == null:
		return
	var lines: PackedStringArray = PackedStringArray()
	lines.append("FPS: %d" % Engine.get_frames_per_second())
	lines.append("State: %s" % controller.get("current_state_name"))
	lines.append("Velocity: %s" % str(controller.get("velocity")))
	lines.append("Grounded: %s" % str(controller.call("is_on_floor")))
	lines.append("Ground Normal: %s" % str(controller.call("get_floor_normal")))
	lines.append("Camera Pitch/Yaw: %.2f / %.2f" % [controller.get("pitch"), controller.rotation_degrees.y])
	_label.text = "\n".join(lines)
