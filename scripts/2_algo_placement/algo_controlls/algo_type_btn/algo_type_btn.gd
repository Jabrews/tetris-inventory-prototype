extends Node

# components
@onready var algo_type_label: Label = $AlgoTypeLabel
@onready var btn_bg : ColorRect = $BG

var algo_type : String = 'auto'

var is_hovered : bool = false

func _ready() -> void:
	refresh_visuals()

func _btn_pressed() :
	
	if algo_type == 'auto' :
		algo_type = 'random'
	else : 
		algo_type = 'auto'
	
	refresh_visuals()
	
func refresh_visuals() :
	
	algo_type_label.text = algo_type	
	
	if algo_type == 'auto' :
		btn_bg.color = Color.GREEN
	else: 
		btn_bg.color = Color.RED
	
	
