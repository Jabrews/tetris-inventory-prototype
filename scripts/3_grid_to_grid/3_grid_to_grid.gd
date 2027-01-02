extends Node

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed('debug_1') :
		print('--------')
		print('CONTAINER')
		print('--------')
		for contained_item : ContainedInventoryItem in GLGridManagersBus.container_contained_items :
			print(contained_item.inventory_item.item_type)
			print(contained_item.inventory_item.item_id)
			print('--------')			
		print('--------')
		print('STASH')
		print('--------')
		for contained_item : ContainedInventoryItem in GLGridManagersBus.stash_contained_items:
			print(contained_item.inventory_item.item_type)
			print(contained_item.inventory_item.item_id)
			print('--------')
