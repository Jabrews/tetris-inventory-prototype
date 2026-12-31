extends Node

# components
@onready var distributor_item_parent : HBoxContainer = $"../../DistributorItemParent"


func _toggle(event_active: bool) :
	
	for distributor_item : Control in distributor_item_parent.get_children() : 
		if event_active : 
			distributor_item.focus_mode = Control.FOCUS_NONE
			distributor_item.mouse_filter = Control.MOUSE_FILTER_IGNORE
		else : 
			distributor_item.focus_mode = Control.FOCUS_ALL
			distributor_item.mouse_filter = Control.MOUSE_FILTER_STOP
	
