extends Node

# components
@onready var initate_grid_blocks : Node = $Logic/InitateGridBlocks
@onready var initate_contained_items : Node = $Logic/InitateContainedItems
@onready var handle_refresh : Node = $Logic/HandleRefresh
@export var parent_inventory_drag_item: Node

var grid_type : String = 'container'
var grid_layout : Dictionary = {
	0 : range(0, 15),
	1 : range(0, 15),
	2 : range(0, 15),
	3 : range(0, 15),
	4 : range(0, 15),
	5 : range(0, 15),
	6 : range(0, 15),
	7 : range(0, 15),
	8 : range(0, 15),
	9 : range(0, 15),
	10 : range(0, 15),
	11 : range(0, 15),
}

var d_inventory_grid : InventoryGrid 

func _ready() -> void:
	

	
	d_inventory_grid = InventoryGrid.new(
		grid_layout,
		GLGridManagersBus.container_contained_items
	)
	
	initate_grid_blocks._initate(d_inventory_grid.grid_layout)
	
	# TODO SET UP
	# create contained items randomly 
	initate_contained_items._initate()
	
	handle_refresh._refresh()
	
	
