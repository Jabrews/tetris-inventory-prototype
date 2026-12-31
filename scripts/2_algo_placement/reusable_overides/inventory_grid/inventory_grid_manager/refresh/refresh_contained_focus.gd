extends Node

### NOTICE ####
# is an overide of the prior reusable class
# this is because we dont have distributor items anymore
# now is just buttons
###############

# components
@onready var parent_contained_inv_items: Control = $"../../../ParentContainedInvItems"

# navigation config
@export var horizontal_penalty: float = 2.0

var item_centers: Dictionary = {}


func _process(_delta: float) -> void:
	
	pass

	#if Input.is_action_just_pressed("debug_1"):
#
	#	print("\n========== CONTAINED ITEM REFERENCES ==========")
	#	print("Total items: ", GLInvGridManagerBus.contained_items.size())
#
	#	for contained_item: ContainedInventoryItem in GLInvGridManagerBus.contained_items:
#
	#		print("\n----------------------------------------")
	#		print("Item type: ", contained_item.inventory_item.item_type)
	#		print("Item ID: ", contained_item.inventory_item.item_id)
	#		print("Placed block: ", contained_item.placed_block)
	#		print("Rotation degrees: ", contained_item.rotation_degrees)
	#		print("Grid layout: ", contained_item.inventory_item.grid_layout)
#
	#	print("\n========== FINAL FOCUS REFERENCES ==========")
	#	print("Total controls: ", parent_contained_inv_items.get_child_count())
#
	#	for contained_item: Control in parent_contained_inv_items.get_children():
#
	#		var item: ContainedInventoryItem = (
	#			contained_item.d_contained_inventory_item
	#		)
#
	#		print("\n----------------------------------------")
	#		print("Node name: ", contained_item.name)
	#		print("Item type: ", item.inventory_item.item_type)
	#		print("Item ID: ", item.inventory_item.item_id)
	#		print("Placed block: ", item.placed_block)
	#		print("Rotation degrees: ", item.rotation_degrees)
	#		print("Calculated center: ", item_centers.get(contained_item))
#
	#		print("\nFocus neighbors:")
	#		print("  Left:   ", contained_item.focus_neighbor_left)
	#		print("  Right:  ", contained_item.focus_neighbor_right)
	#		print("  Top:    ", contained_item.focus_neighbor_top)
	#		print("  Bottom: ", contained_item.focus_neighbor_bottom)
#
	#	print("\n========== END INVENTORY DEBUG ==========\n")


func _refresh(
	contained_items: Array[ContainedInventoryItem],
	grid_layout: Dictionary
) -> void:

	if GLDragItemEventManager.drag_event_active:
		return

	item_centers.clear()

	var items: Array[Control] = []

	# collect contained items
	for child in parent_contained_inv_items.get_children():

		if not child is Control:
			continue

		if child.is_queued_for_deletion():
			continue

		var item: ContainedInventoryItem = (
			child.d_contained_inventory_item
		)

		if item == null or item not in contained_items:
			continue

		var block: Vector2i = item.placed_block

		if not grid_layout.has(block.y) or block.x not in grid_layout[block.y]:
			push_error("Invalid placed block: " + str(block))
			continue

		var cells: Array[Vector2i] = _get_occupied_cells(item)

		if cells.is_empty():
			push_error("Item has no occupied cells")
			continue

		item_centers[child] = _get_item_center(cells)
		items.append(child)


	# TODO FIX

	#if distributor_parent.get_child_count() < 2:
	#	push_error("Missing middle distributor")
	#	return
#
	#var distributor: Control = distributor_parent.get_child(1)

	#distributor.focus_neighbor_bottom = NodePath(".")

	if items.is_empty():
		return

	# sort entire inventory horizontally
	items.sort_custom(_sort_left_to_right)

	# assign focus neighbors
	for i in range(items.size()):

		var item: Control = items[i]

		# horizontal neighbors
		var left: Control = item
		var right: Control = item

		if i > 0:
			left = items[i - 1]

		if i < items.size() - 1:
			right = items[i + 1]

		item.focus_neighbor_left = item.get_path_to(left)
		item.focus_neighbor_right = item.get_path_to(right)

		# vertical neighbors
		var above: Control = _find_vertical_neighbor(
			item,
			Vector2i.UP,
			items
		)

		var below: Control = _find_vertical_neighbor(
			item,
			Vector2i.DOWN,
			items
		)

		# fallback to distributor
		# TODO FIX
		#if above == null:
		#	above = distributor

		# fallback to self
		if below == null:
			below = item

		item.focus_neighbor_top = item.get_path_to(above)
		item.focus_neighbor_bottom = item.get_path_to(below)

	# connect distributor to uppermost item
	var top_item: Control = _get_top_item(items)

	# TODO FIX
	#distributor.focus_neighbor_bottom = (
	#	distributor.get_path_to(top_item)
	#)


func _get_occupied_cells(
	item: ContainedInventoryItem
) -> Array[Vector2i]:

	var cells: Array[Vector2i] = []
	var layout: Dictionary = item.inventory_item.grid_layout

	var angle: float = deg_to_rad(item.rotation_degrees)

	for row in layout:
		for column in layout[row]:

			var cell := Vector2(column, row).rotated(angle)

			var rotated_cell := Vector2i(
				roundi(cell.x),
				roundi(cell.y)
			)

			cells.append(item.placed_block + rotated_cell)

	return cells


func _get_item_center(
	cells: Array[Vector2i]
) -> Vector2:

	var minimum: Vector2i = cells[0]
	var maximum: Vector2i = cells[0]

	for cell in cells:

		minimum.x = mini(minimum.x, cell.x)
		minimum.y = mini(minimum.y, cell.y)

		maximum.x = maxi(maximum.x, cell.x)
		maximum.y = maxi(maximum.y, cell.y)

	# center of rotated bounding box
	return (Vector2(minimum) + Vector2(maximum)) / 2.0


func _sort_left_to_right(
	a: Control,
	b: Control
) -> bool:

	var center_a: Vector2 = item_centers[a]
	var center_b: Vector2 = item_centers[b]

	# prefer upper item when horizontally equal
	if center_a.x == center_b.x:

		if center_a.y == center_b.y:
			return a.get_index() < b.get_index()

		return center_a.y < center_b.y

	return center_a.x < center_b.x


func _find_vertical_neighbor(
	source: Control,
	direction: Vector2i,
	items: Array[Control]
) -> Control:

	var best_item: Control = null
	var best_distance: float = INF
	var best_y: float = INF

	var source_center: Vector2 = item_centers[source]

	for candidate in items:

		if candidate == source:
			continue

		var target_center: Vector2 = item_centers[candidate]

		var difference: Vector2 = target_center - source_center

		# ensure correct vertical direction
		if difference.y * direction.y <= 0:
			continue

		# favor vertically aligned items
		var distance: float = (
			difference.y * difference.y
			+ difference.x * difference.x * horizontal_penalty
		)

		# prefer closer items
		if distance < best_distance:

			best_distance = distance
			best_y = target_center.y
			best_item = candidate

		# prefer upper items when equally distant
		elif distance == best_distance:

			if target_center.y < best_y:
				best_y = target_center.y
				best_item = candidate

	return best_item


func _get_top_item(
	items: Array[Control]
) -> Control:

	var best_item: Control = items[0]
	var best_y: float = INF

	for item in items:

		var center: Vector2 = item_centers[item]

		if center.y < best_y:

			best_y = center.y
			best_item = item

	return best_item
