extends Node

# components
@onready var initate_grid_blocks : Node = $Logic/InitateGridBlocks
@onready var handle_refresh : Node = $Logic/HandleRefresh

var grid_type : String = 'stash'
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
	12 : range(0, 15),
	13 : range(0, 15),
	14 : range(0, 15),
	15 : range(0, 15),
	16 : range(0, 15),
	17 : range(0, 15),
	18 : range(0, 15),
	19 : range(0, 15),	
	20 : range(0, 15),	
	21 : range(0, 15),	
	22 : range(0, 15),	
	23 : range(0, 15),	
	24 : range(0, 15),	
	25 : range(0, 15),	
	26 : range(0, 15),	
	27 : range(0, 15),	
	28 : range(0, 15),	
	29 : range(0, 15),	
	30 : range(0, 15),	
	31 : range(0, 15),	
	32 : range(0, 15),	
}

var d_inventory_grid : InventoryGrid 

func _ready() -> void:
	
	# TODO
	# create contained items randomly first	
	
	d_inventory_grid = InventoryGrid.new(
		grid_layout,
		GLGridManagersBus.stash_contained_items
	)
	
	initate_grid_blocks._initate(d_inventory_grid.grid_layout)
	
	handle_refresh._refresh()
	
	
