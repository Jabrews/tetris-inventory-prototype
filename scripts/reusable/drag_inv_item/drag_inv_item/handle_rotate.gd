extends Node

# components
@onready var parent_drag_item : Control = $"../.."

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("rotate"):
		rotate_item()

func rotate_item() -> void:
	parent_drag_item.rotation_degrees = wrapf(parent_drag_item.rotation_degrees + 90.0, 0.0, 360.0)
