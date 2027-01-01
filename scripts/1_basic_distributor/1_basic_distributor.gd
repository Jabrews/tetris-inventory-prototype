extends Node

var grid_layout : Dictionary = {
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
	}

func _ready() -> void:
	GLInvGridManagerBus.contained_items = [
	ContainedInventoryItem.new(
		InventoryItem.new(
			'crowbar',
			Vector2(288, 128),
			Vector2(1, 1),
			preload("res://models/inventory_items/crowbar/crowbar.png"),
			preload("res://models/inventory_items/crowbar/backdrop_crowbar.png"),
			{
				0 : range(0, 9),
				1 : range(0, 9),
				2 : range(7, 9),
				3 : range(7, 9),
			}
		),
	Vector2i(5,0),
	90.0,
	),
]


	
