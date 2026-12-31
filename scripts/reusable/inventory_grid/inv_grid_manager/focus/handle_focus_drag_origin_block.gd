extends Node

# components
@onready var inventory_grid: GridContainer = $"../../../InventoryGrid"
@onready var parent_inv_grid_manager: Control =$"../../.."


func _ready() -> void:
	GLInvGridManagerBus.connect(
		"focus_drag_origin_block",
		_handle_focus_drag_origin_block
	)


func _handle_focus_drag_origin_block(placed_block: Vector2i) -> void:

	if GLInputManager.input_type != "controller":
		return
		
	# only when distbutor. because no placed block
	if placed_block == Vector2i.ZERO:
		inventory_grid.get_child(1).grab_focus()
		return
		

	var grid_layout: Dictionary = parent_inv_grid_manager.d_inv_grid.grid_layout

	# validate placed block
	if not grid_layout.has(placed_block.y):
		return

	if placed_block.x not in grid_layout[placed_block.y]:
		return

	# convert grid coordinates into child index
	var index: int = (
		placed_block.y * inventory_grid.columns
		+ placed_block.x
	)

	if index >= inventory_grid.get_child_count():
		return

	# grab corresponding grid block focus
	var block: Control = inventory_grid.get_child(index)

	block.grab_focus.call_deferred()
