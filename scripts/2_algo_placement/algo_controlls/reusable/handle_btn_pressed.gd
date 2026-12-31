extends Node

# components
@onready var parent_btn: Control = $"../.."

# scale config
@export var pressed_scale: Vector2 = Vector2(1.1, 1.1)
@export var scale_up_duration: float = 0.08
@export var scale_down_duration: float = 0.12

var scale_tween: Tween
var original_scale: Vector2


func _ready() -> void:
	original_scale = parent_btn.scale


func _process(_delta: float) -> void:

	if Input.is_action_just_pressed("interact"):
		if parent_btn.is_hovered:
			handle_btn_pressed()


func handle_btn_pressed() -> void:
	activate_scale_tween()
	parent_btn._btn_pressed()


func activate_scale_tween() -> void:

	# prevent overlapping tweens
	if scale_tween and scale_tween.is_valid():
		scale_tween.kill()

	scale_tween = create_tween()

	# scale up
	scale_tween.tween_property(
		parent_btn,
		"scale",
		original_scale * pressed_scale,
		scale_up_duration
	).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)

	# scale back down
	scale_tween.tween_property(
		parent_btn,
		"scale",
		original_scale,
		scale_down_duration
	).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN_OUT)
