extends Node

# components
@onready var initate_grid_blocks : Node = $Logic/InitateGridBlocks
@onready var inventory_grid : GridContainer = $InventoryGrid
@onready var toggle_block_hover_available : Node = $Logic/ToggleBlockHoverAvailable
# refresh components
@onready var refresh_block_contains_item : Node = $Logic/Refresh/RefreshBlockContainsItem
@onready var refresh_contained_items : Node = $Logic/Refresh/RefreshContainedItems
@onready var refresh_contained_focus : Node = $Logic/Refresh/RefreshContainedFocus

var d_inv_grid : InventoryGrid = InventoryGrid.new(
	{
		0 : range(0, 28),
		1 : range(0, 28),
		2 : range(0, 28),
		3 : range(0, 28),
		4 : range(0, 28),
		5 : range(0, 28),
		6 : range(0, 28),
		7 : range(0, 28),
		8 : range(0, 28),
		9 : range(0, 28),
		10 : range(0, 28),
		11 : range(0, 28),
	},
	GLInvGridManagerBus.contained_items
)


func _ready() -> void:
	GLDragItemEventManager.connect('toggle_drag_item_event', _handle_toggle_drag_item_event)
	
	initate_grid_blocks._initate(d_inv_grid.grid_layout)
	toggle_block_hover_available._toggle(false)
	
	# just on init we wait before refresh
	await get_tree().process_frame
	
	refresh_grid()
	
func _handle_toggle_drag_item_event(toggle_value : bool) :
	
	GLDragItemEventManager.drag_event_active = 	toggle_value
	
	
	refresh_grid()

func refresh_grid() -> void:

	# refresh occupied grid blocks
	refresh_block_contains_item._refresh(
		d_inv_grid.contained_items,
		d_inv_grid.grid_layout
	)
	
	# TODO see if i can put before refresh grid
	toggle_block_hover_available._toggle(GLDragItemEventManager.drag_event_active)

	# wait for contained item creation to finish
	await refresh_contained_items._refresh(
		d_inv_grid.contained_items
	)

	# calculate focus neighbors
	refresh_contained_focus._refresh(
		d_inv_grid.contained_items,
		d_inv_grid.grid_layout
	)
	
