extends Node

class_name ContainedInventoryItem
 
var inventory_item : InventoryItem
var placed_block : Vector2i
# top left inv_grid_blockm no matter how rotated even if uneven
var rotation_degrees : float


func _init(
	n_inventory_item : InventoryItem,
	n_placed_block : Vector2i,
	n_rotation_degrees : float
) -> void:
	inventory_item = n_inventory_item 
	placed_block = n_placed_block 
	rotation_degrees = n_rotation_degrees 
