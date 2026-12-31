extends Node

# components
@onready var border_patch_rect : NinePatchRect = $"../../BorderPatchRect"
@onready var img_rect : TextureRect = $"../../ImgRect"
@onready var compute_placed_block : Node = $ComputePlacedBlock
@onready var parent_drag_inv_item : Control = $"../.."

var target_placement_score : int = 0
var curr_placement_score : int = 0


# init target 
func _initate_target_placement_score(grid_layout : Dictionary) :
	
	# reset
	target_placement_score = 0
	
	# compute target
	var total: int = 0
	for y in grid_layout:
		total += grid_layout[y].size()
	target_placement_score = total


# handle dropped
func _handle() -> void:

	var item_to_focus: ContainedInventoryItem = null

	# placement successful
	if curr_placement_score == target_placement_score:

		var placed_block: Vector2i = compute_placed_block._compute()

		item_to_focus = ContainedInventoryItem.new(
			parent_drag_inv_item.d_inventory_item,
			placed_block,
			parent_drag_inv_item.rotation_degrees
		)

	# placement unsuccessful
	else:

		# distributor items have no cached reference
		item_to_focus = parent_drag_inv_item.cached_contained_inventory_item

	# create or restore contained item
	if item_to_focus:
		GLInvGridManagerBus.emit_signal(
			"create_contained_item",
			item_to_focus
		)

	# end drag event
	GLDragItemEventManager.emit_signal(
		"toggle_drag_item_event",
		false
	)

	# focus on cached item or new item
	if item_to_focus:
		GLInvGridManagerBus.emit_signal(
			"focus_dropped_contained_item",
			item_to_focus
		)
	
	# if neither item found (distributor) 
	else : 
		GLDistributorBus.emit_signal('call_default_focus')

	# kill instance
	parent_drag_inv_item.queue_free()
	
	
# when updating score
func _recieve_placement_score(addition : int) :
	curr_placement_score += addition
	
	# updating visuals
	if curr_placement_score == target_placement_score : 
		img_rect.modulate.a = 1.0
		
		border_patch_rect.modulate = Color.GREEN
		border_patch_rect.modulate.a = 1.0
	
	elif curr_placement_score == 0 : 	
		img_rect.modulate.a = 0.5
		
		border_patch_rect.modulate.a = 0.0
	
	else :
		img_rect.modulate.a = 0.5
		
		border_patch_rect.modulate = Color.RED
		border_patch_rect.modulate.a = 1.0
	
	
	
