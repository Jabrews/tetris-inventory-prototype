
extends Node

# grid config
const GRID_WIDTH: int = 28
const GRID_HEIGHT: int = 12

const ROTATIONS: Array[float] = [
	0.0,
	90.0,
	180.0,
	270.0
]


func _handle(inventory_item: InventoryItem) -> void:

	var contained_items: Array[ContainedInventoryItem] = (
		GLInvGridManagerBus.contained_items
	)

	# collect currently occupied blocks
	var occupied_blocks: Dictionary = _get_occupied_blocks(
		contained_items
	)

	var placed_block := Vector2i(-1, -1)
	var rotation_degrees: float = 0.0

	# randomize rotation order
	var rotations: Array[float] = ROTATIONS.duplicate()
	rotations.shuffle()

	for rotation in rotations:

		var rotated_cells: Array[Vector2i] = _get_rotated_cells(
			inventory_item,
			rotation
		)

		placed_block = _find_random_position(
			rotated_cells,
			occupied_blocks
		)

		# successful placement
		if placed_block != Vector2i(-1, -1):
			rotation_degrees = rotation
			break

	# no available placement
	if placed_block == Vector2i(-1, -1):
		push_error(
			"No available inventory space for: "
			+ inventory_item.item_type
		)
		return

	# create contained inventory item
	var new_contained_item: ContainedInventoryItem = ContainedInventoryItem.new(
		inventory_item,
		placed_block,
		rotation_degrees
	)

	# register contained item
	GLInvGridManagerBus.emit_signal(
		"create_contained_item",
		new_contained_item
	)

	# refresh inventory grid
	GLInvGridManagerBus.emit_signal(
		"algo_placement_refresh_grid"
	)


func _get_occupied_blocks(
	contained_items: Array[ContainedInventoryItem]
) -> Dictionary:

	var occupied_blocks: Dictionary = {}

	for contained_item in contained_items:

		var rotated_cells: Array[Vector2i] = _get_rotated_cells(
			contained_item.inventory_item,
			contained_item.rotation_degrees
		)

		for cell in rotated_cells:

			var block: Vector2i = contained_item.placed_block + cell

			occupied_blocks[block] = true

	return occupied_blocks


func _get_rotated_cells(
	inventory_item: InventoryItem,
	rotation_degrees: float
) -> Array[Vector2i]:

	var cells: Array[Vector2i] = []
	var layout: Dictionary = inventory_item.grid_layout

	var angle: float = deg_to_rad(rotation_degrees)

	for row in layout:
		for column in layout[row]:

			var cell := Vector2(column, row).rotated(angle)

			var rotated_cell := Vector2i(
				roundi(cell.x),
				roundi(cell.y)
			)

			cells.append(rotated_cell)

	return cells


func _find_random_position(
	rotated_cells: Array[Vector2i],
	occupied_blocks: Dictionary
) -> Vector2i:

	var positions: Array[Vector2i] = []

	# collect all possible grid positions
	for row in range(GRID_HEIGHT):
		for column in range(GRID_WIDTH):
			positions.append(Vector2i(column, row))

	# randomize position order
	positions.shuffle()

	# return first valid random position
	for placed_block in positions:

		if _can_place(
			rotated_cells,
			placed_block,
			occupied_blocks
		):
			return placed_block

	return Vector2i(-1, -1)


func _can_place(
	rotated_cells: Array[Vector2i],
	placed_block: Vector2i,
	occupied_blocks: Dictionary
) -> bool:

	if rotated_cells.is_empty():
		return false

	for cell in rotated_cells:

		var block: Vector2i = placed_block + cell

		# horizontal bounds
		if block.x < 0 or block.x >= GRID_WIDTH:
			return false

		# vertical bounds
		if block.y < 0 or block.y >= GRID_HEIGHT:
			return false

		# existing occupancy
		if occupied_blocks.has(block):
			return false

	return true
