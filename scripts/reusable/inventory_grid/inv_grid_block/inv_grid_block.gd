extends Control

# components
@onready var parent_inv_drag_item : Control = $"../../../ParentInvDragItem"
@onready var detect_rect : ColorRect = $DetectRect

var d_contained_item: ContainedInventoryItem = null
