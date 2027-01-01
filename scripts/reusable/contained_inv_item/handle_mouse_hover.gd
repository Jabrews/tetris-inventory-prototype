extends Node

# components
@onready var parent_contained_item : Control = $"../.."
@onready var hover_border : NinePatchRect =$"../../BorderPatchRect"

func _ready() -> void:
	parent_contained_item.connect('mouse_entered', _handle_mouse_entered)
	parent_contained_item.connect('mouse_exited', _handle_mouse_exited)
	parent_contained_item.connect('focus_entered', _handle_mouse_entered)
	parent_contained_item.connect('focus_exited', _handle_mouse_exited)

func _handle_mouse_entered() :
	
	if parent_contained_item.drag_event_active  :
		return
	
	hover_border.visible = true
	parent_contained_item.is_hovered = true
	
func _handle_mouse_exited() :
	hover_border.visible = false 
	parent_contained_item.is_hovered = false 
