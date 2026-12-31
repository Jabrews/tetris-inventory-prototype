extends Node

@onready var distributor_item_parent : HBoxContainer = $"../../DistributorItemParent"

func _ready() -> void:
	GLDistributorBus.connect('call_default_focus', _handle_call_default_focus)

func _handle_call_default_focus() :
	var child : Control = distributor_item_parent.get_child(1)
	child.grab_focus()
