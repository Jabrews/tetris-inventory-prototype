extends Node

# components
@onready var contained_inv_items_parent : Control = $"../../../ParentContainedInvItems"


func _ready() -> void:
	GLInvGridManagerBus.connect(
		"focus_dropped_contained_item",
		_handle_focus_dropped_contained_item,
		
	)

func _handle_focus_dropped_contained_item(contained_item : ContainedInventoryItem) :

	if GLInputManager.input_type != "controller":
		return
	
	if not contained_item : 
		push_error('1 cant find contained item : ', contained_item, ' even though focus placement called')
	
	for contained_inv_item : Control in contained_inv_items_parent.get_children() : 
		if contained_inv_item.d_contained_inventory_item == contained_item : 
			contained_inv_item.grab_focus()
			return
	
		push_error('2 cant find contained item : ', contained_item, ' even though focus placement called')

	
