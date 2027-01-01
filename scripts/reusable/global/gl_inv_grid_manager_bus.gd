extends Node

var contained_items : Array[ContainedInventoryItem] = []

signal create_contained_item(contained_item : ContainedInventoryItem)
signal remove_contained_item(contained_item : ContainedInventoryItem)

# focus
# called when picking up inventory item to start at right origin block (placed block)
signal focus_drag_origin_block(placed_block: Vector2i)
# called after sucesfully dropping item
signal focus_dropped_contained_item(contained_item : ContainedInventoryItem)


# 2 algo placement
signal algo_placement_refresh_grid()
