extends Node

class_name InventoryItem

var item_type: String
var item_size: Vector2
var item_img_scale_override: Vector2
var item_img: Texture2D
var backdrop_img : Texture2D
var grid_layout: Dictionary
var item_id : int

func _init(
	n_item_type: String,
	n_item_size: Vector2,
	n_item_img_scale_override: Vector2,
	n_item_img: Texture2D,
	n_backdrop_img : Texture2D,
	n_grid_layout : Dictionary,
) -> void:
	item_type = n_item_type
	item_size = n_item_size
	item_img_scale_override = n_item_img_scale_override
	item_img = n_item_img
	backdrop_img = n_backdrop_img
	grid_layout = n_grid_layout
	item_id = get_instance_id()


func print_item() -> void:
	print("Item Type: ", item_type)
	print("Item Size: ", item_size)
	print("Image Scale Override: ", item_img_scale_override)
	print("Item Image: ", item_img)
	print('Backdrop Image: ', backdrop_img)
	print('Item Grid Layout : ', grid_layout)
	print("Item ID : ", item_id)
