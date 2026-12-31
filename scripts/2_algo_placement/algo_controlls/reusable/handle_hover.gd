extends Node

# components
@onready var parent_btn : Control = $"../.."
@onready var hover_border : Control = $"../../HoverBorder"


func _ready() -> void:
	parent_btn.connect('mouse_entered', _handle_mouse_entered)
	parent_btn.connect('mouse_exited', _handle_mouse_exited)
	parent_btn.connect('focus_entered', _handle_mouse_entered)
	parent_btn.connect('focus_exited', _handle_mouse_exited)

func _handle_mouse_entered() :
	hover_border.visible = true
	parent_btn.is_hovered = true
	
func _handle_mouse_exited() :
	hover_border.visible = false 
	parent_btn.is_hovered = false
