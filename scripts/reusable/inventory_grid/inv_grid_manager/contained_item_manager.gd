extends Node


func _ready() -> void:
	GLInvGridManagerBus.connect('create_contained_item', _handle_create_contained_item)
	GLInvGridManagerBus.connect('remove_contained_item', _handle_remove_contained_item)

func _handle_create_contained_item(contained_item: ContainedInventoryItem) :
	
	if not contained_item : 
		push_error('failed creating : ', contained_item)
		return
		
	GLInvGridManagerBus.contained_items.append(contained_item)

func _handle_remove_contained_item(contained_item : ContainedInventoryItem):
	
	if not contained_item : 
		push_error('failed removing : ', contained_item)
		return
	
	GLInvGridManagerBus.contained_items.erase(contained_item)
