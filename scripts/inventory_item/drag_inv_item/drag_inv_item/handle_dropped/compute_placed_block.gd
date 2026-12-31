extends Node

# components
@onready var parent_drag_item : Control = $"../../.."
@onready var inventory_grid_manager : Control = $"../../../../../InvGridManager"


func _compute() -> Vector2i:
	
	# NOTE : IDK wtf is happening here. 
	# but... the 'placed block' should always be top left quad
	
	
	var pivot_position: Vector2 = (
		parent_drag_item.get_global_transform() * parent_drag_item.pivot_offset
	)
	
	var inventory_grid : GridContainer = inventory_grid_manager.inventory_grid

	for block in inventory_grid.get_children():
		if block.get_global_rect().has_point(pivot_position):
			var index: int = block.get_index()

			return Vector2i(
				index % inventory_grid.columns,
				floori(float(index) / inventory_grid.columns)
			)
			
	return Vector2i(-1, -1)
