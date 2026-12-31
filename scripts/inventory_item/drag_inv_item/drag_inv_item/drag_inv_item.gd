extends Control

# components 
@onready var img_rect : TextureRect = $ImgRect
@onready var initate_grid_blocks : Node = $Logic/InitateGridBlocks
@onready var parent_drag_grid_blocks : GridContainer = $ParentDragGridBlocks
@onready var handle_dropped : Node = $Logic/HandleDropped

var d_inventory_item : InventoryItem
var cached_contained_inventory_item : ContainedInventoryItem 

func _process(_delta: float) -> void:
	if Input.is_action_just_released('interact') :
		handle_dropped._handle()

func _ready() -> void:
	
	# Center the pivot on the top-left (0, 0) cell
	pivot_offset = Vector2(32/ 2.0, 32/ 2.0)
	
	img_rect.texture = d_inventory_item.item_img
	
	self.custom_minimum_size = d_inventory_item.item_size
	self.custom_maximum_size = d_inventory_item.item_size
	
	self.img_rect.scale = d_inventory_item.item_img_scale_override
	
	initate_grid_blocks._initate(d_inventory_item.grid_layout)
	handle_dropped._initate_target_placement_score(d_inventory_item.grid_layout)
	
	# load correct inital rotation if applicable (not coming from distributor)
	if cached_contained_inventory_item : 
		self.rotation_degrees = cached_contained_inventory_item.rotation_degrees
	
	
	GLDragItemEventManager.emit_signal('toggle_drag_item_event', true)
	
	if cached_contained_inventory_item : 
		GLInvGridManagerBus.emit_signal('focus_drag_origin_block', cached_contained_inventory_item.placed_block)
	else : 
		GLInvGridManagerBus.emit_signal('focus_drag_origin_block', Vector2i.ZERO)
