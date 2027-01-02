extends Node

class_name InventoryGrid

var grid_layout: Dictionary
var contained_items : Array[ContainedInventoryItem]

#
func _init(
	n_grid_layout : Dictionary,
	n_contained_items : Array[ContainedInventoryItem],
) -> void:
	grid_layout = n_grid_layout
	contained_items = n_contained_items
