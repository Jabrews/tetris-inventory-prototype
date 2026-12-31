extends Node

# components
# TEST
@onready var fps_label: Label = $Label


func _process(_delta: float) -> void:
	fps_label.text = "FPS: %d" % Engine.get_frames_per_second()
