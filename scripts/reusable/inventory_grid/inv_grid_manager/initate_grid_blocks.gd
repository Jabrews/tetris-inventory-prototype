extends Node

# components
@onready var inv_grid_block_ps : PackedScene = preload("res://scenes/reusable/inventory_grid/inv_grid_block/inv_grid_block.tscn")
@onready var parent_inventory_grid : GridContainer = $"../../InventoryGrid"

func _initate(grid_layout: Dictionary) -> void:
	
	# clear previous grid
	for child in parent_inventory_grid.get_children():
		parent_inventory_grid.remove_child(child)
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

	parent_inventory_grid.columns = columns

	# create grid blocks
	for y in range(rows):
		for x in range(columns):
			var block = inv_grid_block_ps.instantiate()
			parent_inventory_grid.add_child(block)
	

	
