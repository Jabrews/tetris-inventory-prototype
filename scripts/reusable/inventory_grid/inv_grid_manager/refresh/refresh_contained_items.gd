extends Node

# components
@onready var contained_inv_item_ps: PackedScene = preload("res://scenes/reusable/contained_inv_item/contained_inv_item.tscn")
@onready var parent_contained_inv_items: Control = $"../../../ParentContainedInvItems"
@onready var block_grid : GridContainer = $"../../../BlockGrid"
@onready var parent_inv_drag_item: Control = $"../../../../ParentInvDragItem"


func _refresh(
	contained_items: Array[ContainedInventoryItem]
) -> void:
	

	# cache previous instances locally
	var prior_cached_instances: Array[Node] = (
		parent_contained_inv_items.get_children()
	)

	# create new instances
	for contained_inv_item: ContainedInventoryItem in contained_items:

		var contained_item_instance: Control = contained_inv_item_ps.instantiate()

		contained_item_instance.d_contained_inventory_item = contained_inv_item
		contained_item_instance.drag_event_active = GLDragItemEventManager.drag_event_active
		contained_item_instance.c_block_grid = block_grid
		contained_item_instance.parent_inv_drag_item = parent_inv_drag_item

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
