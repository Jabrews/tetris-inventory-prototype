extends Node

# components
@onready var parent_contained_item : Control = $"../.."
@onready var drag_inv_item_ps : PackedScene = preload("res://scenes/reusable/drag_inv_item/drag_inv_item.tscn")
#@onready var parent_inv_drag_item : Node = $"../../../../../ParentInvDragItem"

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed('interact') :
		if parent_contained_item.is_hovered :
			create_drag_item()
			
func create_drag_item() :
	
	GLInvGridManagerBus.emit_signal('remove_contained_item', parent_contained_item.d_contained_inventory_item)
	
	var drag_item_instance : Control = drag_inv_item_ps.instantiate()
	
	drag_item_instance.cached_contained_inventory_item = parent_contained_item.d_contained_inventory_item
	drag_item_instance.d_inventory_item = parent_contained_item.d_contained_inventory_item.inventory_item
	drag_item_instance.block_grid = parent_contained_item.c_block_grid
	
	parent_contained_item.parent_inv_drag_item.add_child(drag_item_instance)
	
	
	
	
	
	
	
