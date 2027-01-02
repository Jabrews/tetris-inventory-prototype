extends Control

# components
@onready var detect_rect : ColorRect = $DetectRect
var parent_inventory_drag_item : Control

var d_contained_item: ContainedInventoryItem = null
