extends Node

# components
@onready var parent_distributor : Control = $"../.."
@onready var hover_border : NinePatchRect = $"../../HoverBorder"

func _ready() -> void:
	parent_distributor.connect('mouse_entered', _handle_mouse_entered)
	parent_distributor.connect('mouse_exited', _handle_mouse_exited)
	parent_distributor.connect('focus_entered', _handle_mouse_entered)
	parent_distributor.connect('focus_exited', _handle_mouse_exited)

func _handle_mouse_entered() :
	hover_border.visible = true
	parent_distributor.is_hovered = true
	
func _handle_mouse_exited() :
	hover_border.visible = false 
	parent_distributor.is_hovered = false 
