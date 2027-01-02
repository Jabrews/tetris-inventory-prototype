extends Node

@onready var parent_grid_manager : Control = $"../.."

func _ready() -> void:
	GLGridManagersBus.connect('create_contained_item', _handle_create_contained_item)
	GLGridManagersBus.connect('remove_contained_item', _handle_remove_contained_item)

func _handle_create_contained_item(contained_inventory_item : ContainedInventoryItem, grid_type : String) :
	
	if grid_type != parent_grid_manager.grid_type :
		pass
		
	var contained_items : Array[ContainedInventoryItem] = get_contained_items(grid_type)
	
	contained_items.append(contained_inventory_item)

func _handle_remove_contained_item(contained_inventory_item : ContainedInventoryItem, grid_type : String) :
	
	if grid_type != parent_grid_manager.grid_type :
		pass
		
	var contained_items : Array[ContainedInventoryItem] = get_contained_items(grid_type)
		
	contained_items.erase(contained_inventory_item)
	
	
func get_contained_items(grid_type : String) -> Array[ContainedInventoryItem] :
	match grid_type : 
		'stash' :
			return GLGridManagersBus.stash_contained_items
		'container' :
			return GLGridManagersBus.container_contained_items
		_ : 
			push_error('bad grid type : ', grid_type)
			return []
