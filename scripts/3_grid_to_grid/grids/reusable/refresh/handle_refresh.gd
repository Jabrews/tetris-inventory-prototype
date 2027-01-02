extends Node

func _refresh() :
	
	# NOTE 
	# ORDER MATTERS
	
	for refresh_node : Node in get_children() : 	
		refresh_node._refresh()
		
		
