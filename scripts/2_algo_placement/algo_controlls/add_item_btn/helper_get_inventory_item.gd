extends Node


func _get_item(item_type: String) -> InventoryItem:

	match item_type:

		"crowbar":
			return InventoryItem.new(
				"crowbar",
				Vector2(288, 128),
				Vector2(1, 1),
				preload("res://models/inventory_items/crowbar/crowbar.png"),
				preload("res://models/inventory_items/crowbar/backdrop_crowbar.png"),
				{
					0: range(0, 9),
					1: range(0, 9),
					2: range(7, 9),
					3: range(7, 9),
				}
			)

		"medkit":
			return InventoryItem.new(
				"medkit",
				Vector2(160, 128),
				Vector2(0.96, 0.96),
				preload("res://models/inventory_items/medkit/medkit.png"),
				preload("res://models/inventory_items/medkit/medkit_backdrop.png"),
				{
					0: range(0, 5),
					1: range(0, 5),
					2: range(0, 5),
					3: range(0, 5),
				}
			)

		"rock":
			return InventoryItem.new(
				"rock",
				Vector2(64, 64),
				Vector2(1, 1),
				preload("res://models/inventory_items/rock/rock.png"),
				preload("res://models/inventory_items/rock/rock_backdrop.png"),
				{
					0: range(0, 2),
					1: range(0, 2),
				}
			)

		_:
			push_error("Unknown inventory item: " + item_type)
			return null
