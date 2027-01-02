extends Node

# components
@onready var parent_grid_manager : Control = $"../../.."
@onready var contained_inv_item_ps: PackedScene = preload("res://scenes/reusable/contained_inv_item/contained_inv_item.tscn")
@export var parent_contained_inv_items: Control 
@export var block_grid : GridContainer

func _refresh() -> void:
	
	var grid_type : String = parent_grid_manager.grid_type
	var contained_items : Array[ContainedInventoryItem] = get_contained_items(grid_type)

	# cache previous instances locally
	var prior_cached_instances: Array[Node] = (
		parent_contained_inv_items.get_children()
	)

	# create new instances
	for contained_inv_item: ContainedInventoryItem in contained_items:

		var contained_item_instance: Control = contained_inv_item_ps.instantiate()

		contained_item_instance.d_contained_inventory_item = contained_inv_item
		contained_item_instance.drag_event_active = GLDragItemEventManager.drag_event_active
		contained_item_instance.parent_inv_drag_item = parent_contained_inv_items
		contained_item_instance.c_block_grid = block_grid

		parent_contained_inv_items.add_child(contained_item_instance)

	# allow new instances to initialize
	await get_tree().process_frame

	# remove previous instances
	for child in prior_cached_instances:

		if not is_instance_valid(child):
			continue

		if child.get_parent() == parent_contained_inv_items:
			parent_contained_inv_items.remove_child(child)
			child.queue_free()
			
			
func get_contained_items(grid_type : String) :
	
	match grid_type : 	
		'container' :
			return GLGridManagersBus.container_contained_items
		'stash' :
			return GLGridManagersBus.stash_contained_items
		_ :
			push_error('unable to find grid type : ', grid_type)
	
