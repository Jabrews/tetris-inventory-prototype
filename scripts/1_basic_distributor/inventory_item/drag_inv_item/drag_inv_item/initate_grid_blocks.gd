extends Node

# components
@onready var parent_drag_grid_blocks: GridContainer = $"../../ParentDragGridBlocks"
@onready var drag_grid_block_ps: PackedScene = preload("res://scenes/1_basic_distributor/inventory_item/drag_inv_item/drag_grid_block.tscn")


func _initate(grid_layout: Dictionary) -> void:
	
	# wait a quick second for parent grid to be repositioned 
	await get_tree().process_frame
	
	# clear previous grid
	for child in parent_drag_grid_blocks.get_children():
		parent_drag_grid_blocks.remove_child(child)
		child.queue_free()

	var rows: int = 0
	var columns: int = 0

	# determine grid dimensions
	for y in grid_layout:
		rows = maxi(rows, y + 1)

		for x in grid_layout[y]:
			columns = maxi(columns, x + 1)

	if columns == 0:
		return

	parent_drag_grid_blocks.columns = columns

	# create grid blocks
	for y in range(rows):
		for x in range(columns):
			var block = drag_grid_block_ps.instantiate()

			if x in grid_layout.get(y, []):
				block.grid_type = "occupied"
			else:
				block.grid_type = "empty"

			parent_drag_grid_blocks.add_child(block)
