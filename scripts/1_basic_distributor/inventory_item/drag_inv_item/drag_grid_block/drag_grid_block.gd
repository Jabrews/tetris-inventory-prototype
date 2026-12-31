extends Control 

# components
@onready var detect_rect : ColorRect = $DetectRect
@onready var handle_dropped : Node = $"../../Logic/HandleDropped"

var grid_type : String
var placement_sources: Dictionary = {}
var placement_valid: bool = false


func _receive_placement_state(source_id: int, is_valid: bool) -> void:
	placement_sources[source_id] = is_valid

	_refresh_placement_state()


func _remove_placement_state(source_id: int) -> void:
	placement_sources.erase(source_id)

	_refresh_placement_state()


func _refresh_placement_state() -> void:
	var new_valid: bool = (
		placement_sources.size() == 1
		and true in placement_sources.values()
	)

	if new_valid == placement_valid:
		return

	placement_valid = new_valid

	var addition: int = 1 if placement_valid else -1

	# use your existing placement manager reference
	handle_dropped._recieve_placement_score(addition)
