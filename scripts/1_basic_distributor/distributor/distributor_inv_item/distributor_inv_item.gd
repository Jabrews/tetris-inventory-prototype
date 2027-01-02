extends Control

# components 
@onready var img_rect : TextureRect = $ImgRect
var block_grid : GridContainer


var d_inventory_item : InventoryItem
var is_hovered : bool = false



func _ready() -> void:
	
	img_rect.texture = d_inventory_item.item_img
	
	self.custom_minimum_size = d_inventory_item.item_size
	self.custom_maximum_size = d_inventory_item.item_size
	
	self.img_rect.scale = d_inventory_item.item_img_scale_override
	
