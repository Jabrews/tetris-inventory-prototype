extends Node

# components
@onready var block_grid : GridContainer = $"../../BlockGrid"
@onready var toggle_focus_repeat : Node = $ToggleFocusRepeat


func _toggle(event_active: bool) :
	
	for inventory_grid_cube : Control in block_grid.get_children() :
		if event_active  :
			inventory_grid_cube.focus_mode = Control.FOCUS_ALL
		else : 
			inventory_grid_cube.focus_mode = Control.FOCUS_NONE
	
	toggle_focus_repeat._toggle(event_active)
	
		
		

	
