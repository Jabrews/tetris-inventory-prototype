extends Node

# components
@onready var handle_hover_available: Node = $Logic/HandleHoverAvailable
@onready var distributor_item_parent : HBoxContainer =$DistributorItemParent
@onready var distributor_inventory_item_ps : PackedScene = preload("res://scenes/1_basic_distributor/distributor/distributor_inv_item/distributor_inv_item.tscn")
@onready var block_grid : GridContainer = $"../InvGridManager/BlockGrid"

var event_active : bool = false


var distributor_inventory_items : Array[InventoryItem] = [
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


func _ready() :
	GLDragItemEventManager.connect('toggle_drag_item_event', _handle_toggle_drag_item_event)
	GLInputManager.connect('recieve_input_type_changed', _handle_recieve_input_type_changed)
	
		
	# create distributor items
	for distributor_inventory_item : InventoryItem in distributor_inventory_items : 
		var item_instance : Control = distributor_inventory_item_ps.instantiate()
		item_instance.d_inventory_item = distributor_inventory_item
		item_instance.block_grid = block_grid
		distributor_item_parent.add_child(item_instance)	
		
	# grab default focus on first child
	distributor_item_parent.get_child(0).grab_focus.call_deferred()
	
	# HACK let manager create grid
	await get_tree().process_frame
	
	_handle_toggle_drag_item_event(false)	
	
	
func _handle_toggle_drag_item_event(toggle_value: bool) -> void:
	event_active = toggle_value

	handle_hover_available._toggle(event_active)

	await get_tree().process_frame


func _handle_recieve_input_type_changed(input_type : String) :
	if input_type == 'controller' :
		if not event_active:
			if distributor_item_parent.get_child_count() > 0:
				distributor_item_parent.get_child(0).grab_focus()
	
