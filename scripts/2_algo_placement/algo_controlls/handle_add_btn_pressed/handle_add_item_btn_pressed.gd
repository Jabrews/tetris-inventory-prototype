extends Node

# components
@onready var algo_type_btn : Control = $"../../ControllsHBox/AlgoTypeMargin/AlgoTypeBtn"
@onready var handle_auto_placement : Node = $HandleAutoPlacement
@onready var handle_random_placement : Node = $HandleRandomPlacement

func _ready() -> void:
	GLAlgoControllsBus.connect('add_item_btn_pressed', _handle_add_item_btn_pressed)

func _handle_add_item_btn_pressed(inventory_item : InventoryItem) :
	
	var algo_type : String = algo_type_btn.algo_type
	
	match algo_type : 
		'auto' :
			handle_auto_placement._handle(inventory_item)
		'random' :
			handle_random_placement._handle(inventory_item)
		_ : 
			push_error('invalid algo type during creation : ', algo_type)
