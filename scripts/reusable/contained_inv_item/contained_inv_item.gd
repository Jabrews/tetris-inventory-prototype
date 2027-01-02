extends Control

# components
@onready var img_rect: TextureRect = $ImgRect
@onready var hover_border: NinePatchRect = $BorderPatchRect
@onready var backdrop_rect : TextureRect = $BackdropRect
var parent_inv_drag_item : Control
var c_block_grid: GridContainer 

# config
const BLOCK_SIZE: int = 32

var d_contained_inventory_item: ContainedInventoryItem

var is_hovered: bool = false
var drag_event_active: bool = false



func _ready() -> void:
	
	if not c_block_grid : 
		push_error('unable to find block grid')
		print_stack()

	# NOTICE
	# pivot for contained item is top left
	# this is because the placed block is detected by that

	var item: InventoryItem = d_contained_inventory_item.inventory_item

	pivot_offset = Vector2(16, 16)

	img_rect.texture = item.item_img
	img_rect.scale = item.item_img_scale_override
	backdrop_rect.texture = item.backdrop_img

	custom_minimum_size = item.item_size
	size = item.item_size

	rotation_degrees = d_contained_inventory_item.rotation_degrees

	# prevent children from intercepting mouse detection
	img_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hover_border.mouse_filter = Control.MOUSE_FILTER_IGNORE

	# allow layout updates without showing an incorrectly positioned item
	var original_alpha: float = modulate.a
	modulate.a = 0.0
	visible = true

	await RenderingServer.frame_post_draw

	_place_item()

	modulate.a = original_alpha


func _has_point(point: Vector2) -> bool:

	if d_contained_inventory_item == null:
		return false

	var grid_layout: Dictionary = (
		d_contained_inventory_item.inventory_item.grid_layout
	)

	var column: int = floori(point.x / 32.0)
	var row: int = floori(point.y / 32.0)

	# check if row exists
	if not grid_layout.has(row):
		return false

	# check if column is occupied
	return column in grid_layout[row]

func _place_item() -> void:
	var placed_block: Vector2i = d_contained_inventory_item.placed_block

	var index: int = (
		placed_block.y * c_block_grid.columns
		+ placed_block.x
	)

	var block: Control = c_block_grid.get_child(index)

	# center of the saved inventory block
	var target_position: Vector2 = (
		block.get_global_transform() * (block.size / 2.0)
	)

	# convert to parent coordinates
	var parent_item := get_parent() as CanvasItem

	if parent_item:
		target_position = (
			parent_item.get_global_transform().affine_inverse()
			* target_position
		)

	# align the fixed rotation pivot
	position = target_position - pivot_offset
