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
	GLInvGridManagerBus.contained_items = []


	
