extends Node

# components
@onready var parent_drag_item: Control =$"../.."
@onready var inventory_grid: GridContainer = $"../../../../InvGridManager/InventoryGrid"

@export var snap_margin: float = 4.0

var input_type: String = "keyboard"


func _ready() -> void:
	input_type = GLInputManager.input_type


func _process(_delta: float) -> void:
	var target_position: Vector2

	if input_type == "keyboard":
		target_position = parent_drag_item.get_global_mouse_position()
		target_position = _get_snap_position(target_position)

	else:
		var focused_control: Control = get_viewport().gui_get_focus_owner()

		if not focused_control:
			return

		target_position = focused_control.get_global_rect().get_center()

	# convert to parent coordinates
	var parent_item : Control = parent_drag_item.get_parent()

	if parent_item:
		target_position = parent_item.get_global_transform().affine_inverse() * target_position

	parent_drag_item.position = target_position - parent_drag_item.pivot_offset


func _get_snap_position(mouse_position: Vector2) -> Vector2:
	
	if not is_instance_valid(inventory_grid):
		return mouse_position

	# outside inventory: allow free movement
	if not inventory_grid.get_global_rect().grow(snap_margin).has_point(mouse_position):
		return mouse_position

	var closest_distance: float = INF
	var snap_position: Vector2 = mouse_position

	for block in inventory_grid.get_children():
		var rect: Rect2 = block.get_global_rect()

		if not rect.grow(snap_margin).has_point(mouse_position):
			continue

		var center := rect.get_center()
		var distance := center.distance_squared_to(mouse_position)

		if distance < closest_distance:
			closest_distance = distance
			snap_position = center

	return snap_position
