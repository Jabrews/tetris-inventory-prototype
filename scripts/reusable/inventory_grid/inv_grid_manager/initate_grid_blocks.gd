extends Node

# components
@onready var inv_grid_block_ps : PackedScene = preload("res://scenes/reusable/inventory_grid/inv_grid_block/inv_grid_block.tscn")
@export var block_grid : GridContainer
@export var parent_grid_manager : Node

func _initate(grid_layout: Dictionary) -> void:
	
	# clear previous grid
	for child in block_grid.get_children():
		block_grid.remove_child(child)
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

	block_grid.columns = columns

	# create grid blocks
	for y in range(rows):
		for x in range(columns):
			var block = inv_grid_block_ps.instantiate()
			block.parent_inventory_drag_item = parent_grid_manager.parent_inventory_drag_item
			block_grid.add_child(block)
	

	
