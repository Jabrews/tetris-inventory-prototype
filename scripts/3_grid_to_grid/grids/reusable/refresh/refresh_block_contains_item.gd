extends Node

# components
@onready var parent_grid_manager : Control = $"../../.."
@export var block_grid : GridContainer

func _refresh() :
	
	var	grid_type : String = parent_grid_manager.grid_type
	
	var grid_layout : Dictionary = parent_grid_manager.grid_layout
	var contained_items : Array[ContainedInventoryItem] = get_contained_items(grid_type)	
	
	
	# reset grid blocks
	for block in block_grid.get_children():
		block.d_contained_item = null
		block.modulate = Color.WHITE

	for contained_item in contained_items:
		var item_layout: Dictionary = contained_item.inventory_item.grid_layout
		var origin: Vector2i = contained_item.placed_block

		var rotation_steps: int = posmod(
			roundi(contained_item.rotation_degrees / 90.0),
			4
		)

		for y in item_layout:
			for x in item_layout[y]:
				var cell := Vector2i(x, y)

				# rotate around original placement pivot
				for i in range(rotation_steps):
					cell = Vector2i(-cell.y, cell.x)

				# apply placement coordinate
				cell += origin

				# ensure grid cell exists
				if not (cell.x in grid_layout.get(cell.y, [])):
					continue

				var index: int = cell.y * block_grid.columns + cell.x
				var block = block_grid.get_child(index)

				block.d_contained_item = contained_item
				block.modulate = Color.RED



func get_contained_items(grid_type : String) :
	
	match grid_type : 	
		'container' :
			return GLGridManagersBus.container_contained_items
		'stash' :
			return GLGridManagersBus.stash_contained_items
		_ :
			push_error('unable to find grid type : ', grid_type)
	
