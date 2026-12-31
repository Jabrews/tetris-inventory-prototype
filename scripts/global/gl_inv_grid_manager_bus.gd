extends Node

var contained_items : Array[ContainedInventoryItem] = [
	ContainedInventoryItem.new(
		InventoryItem.new(
			'crowbar',
			Vector2(288, 128),
			Vector2(1, 1),
			preload("res://models/inventory_items/crowbar/crowbar.png"),
			{
				0 : range(0, 9),
				1 : range(0, 9),
				2 : range(7, 9),
				3 : range(7, 9),
			}
		),
	Vector2i(5,0),
	90.0,
	),
]

signal create_contained_item(contained_item : ContainedInventoryItem)
signal remove_contained_item(contained_item : ContainedInventoryItem)

# focus
# called when picking up inventory item to start at right origin block (placed block)
signal focus_drag_origin_block(placed_block: Vector2i)
# called after sucesfully dropping item
signal focus_dropped_contained_item(contained_item : ContainedInventoryItem)
