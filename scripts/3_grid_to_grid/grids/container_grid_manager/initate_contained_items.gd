extends Node

var inital_inventory_items : Array[InventoryItem] = [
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
	InventoryItem.new(
		'medkit',
		Vector2(160, 128),
		Vector2(0.96, 0.96),
		preload("res://models/inventory_items/medkit/medkit.png"),
		preload("res://models/inventory_items/medkit/medkit_backdrop.png"),
		{
			0 : range(0, 5),
			1 : range(0, 5),
			2 : range(0, 5),
			3 : range(0, 5),
		}
	),
	InventoryItem.new(
		'rock',
		Vector2(64, 64),
		Vector2(1, 1),
		preload("res://models/inventory_items/rock/rock.png"),
		preload("res://models/inventory_items/rock/rock_backdrop.png"),
		{
			0 : range(0, 2),
			1 : range(0, 2),
		}
	)
]

func _initate() :
	
	for item : InventoryItem in inital_inventory_items : 
		# add item randomly to quad using placement algo
		# add to contained items
		# refresh after each item
		return
		
