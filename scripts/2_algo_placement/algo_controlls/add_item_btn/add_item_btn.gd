extends Node

# components
@onready var item_type_label: Label = $ItemTypeLabel
# helper components
@onready var helper_get_inventory_item : Node = $Logic/HelperGetInventoryItem

# item configuration
@export_enum("crowbar", "medkit", "rock")
var item_type: String = "crowbar"

var d_inventory_item: InventoryItem

var is_hovered : bool = false

func _ready() -> void:

	d_inventory_item = helper_get_inventory_item._get_item(item_type)

	item_type_label.text = d_inventory_item.item_type

func _btn_pressed() :
	
	GLAlgoControllsBus.emit_signal('add_item_btn_pressed', d_inventory_item)	
	
	pass
