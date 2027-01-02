extends Node

# components
@onready var parent_inv_grid_block: Control =$"../.."
@onready var detect_rect: ColorRect = $"../../DetectRect"
@onready var accept_rect: ColorRect = $"../../DetermineRects/AcceptRect"
@onready var deny_rect: ColorRect = $"../../DetermineRects/DenyRect"

# cached placement state
var cached_drag_grid_block: Control = null
var cached_placement_valid: bool = false


func _ready() -> void:
	accept_rect.visible = false
	deny_rect.visible = false
	set_process(false)
	
	GLDragItemEventManager.connect('toggle_drag_item_event', _handle_toggle_drag_item_event)
	


func _process(_delta: float) -> void:
	var inventory_rect := _get_rect(detect_rect)

	for inv_drag_item in parent_inv_grid_block.parent_inventory_drag_item.get_children():
		for drag_grid_block in inv_drag_item.drag_grid_blocks.get_children():

			if not (drag_grid_block is Control):
				continue
			

			if drag_grid_block.grid_type == "empty":
				continue

			var drag_rect := _get_rect(drag_grid_block.detect_rect)

			if inventory_rect.intersects(drag_rect):
				var is_valid: bool = parent_inv_grid_block.d_contained_item == null

				_update_hover(drag_grid_block, is_valid)
				return

	# no overlapping blocks
	_update_hover(null, false)


func _update_hover(new_block: Control, is_valid: bool) -> void:
	
	
	if new_block == cached_drag_grid_block and is_valid == cached_placement_valid:
		return

	var source_id: int = parent_inv_grid_block.get_instance_id()

	# remove previous overlap
	if is_instance_valid(cached_drag_grid_block):
		if cached_drag_grid_block != new_block:
			cached_drag_grid_block._remove_placement_state(source_id)

	# update cached state
	cached_drag_grid_block = new_block
	cached_placement_valid = is_valid

	accept_rect.visible = new_block != null and is_valid
	deny_rect.visible = new_block != null and not is_valid

	# report placement state
	if new_block:
		new_block._receive_placement_state(source_id, is_valid)

# get rectangle accounting for rotation and scale
func _get_rect(rect: Control) -> Rect2:
	return rect.get_global_transform() * Rect2(
		Vector2.ZERO,
		rect.size
	)
	
func _handle_toggle_drag_item_event(toggle_value: bool) -> void:
	
	if not toggle_value:
		_update_hover(null, false)

	set_process(toggle_value)
