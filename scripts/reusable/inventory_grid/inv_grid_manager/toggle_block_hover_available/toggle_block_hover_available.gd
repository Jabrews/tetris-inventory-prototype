extends Node

# components
@onready var inventory_grid_manager : Control = $"../.."
@onready var toggle_focus_repeat : Node = $ToggleFocusRepeat


func _toggle(event_active: bool) :
	
	var inventory_grid : GridContainer = inventory_grid_manager.inventory_grid
	
	for inventory_grid_cube : Control in inventory_grid.get_children() :
		if event_active  :
			inventory_grid_cube.focus_mode = Control.FOCUS_ALL
		else : 
			inventory_grid_cube.focus_mode = Control.FOCUS_NONE
	
	toggle_focus_repeat._toggle(event_active)
	
		
		

	
