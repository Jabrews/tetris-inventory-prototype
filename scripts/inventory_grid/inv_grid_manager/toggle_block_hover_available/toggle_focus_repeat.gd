extends Node

# repeat config
@export var initial_delay: float = 0.4
@export var repeat_delay: float = 0.05
@export var stick_threshold: float = 0.3

var repeat_timer: float = 0.0
var previous_side: int = -1


func _ready() -> void:
	set_process(false)
	set_process_input(false)


func _toggle(event_active: bool) -> void:
	repeat_timer = 0.0
	previous_side = -1

	set_process(event_active)
	set_process_input(event_active)


# prevent default thumbstick focus movement
func _input(event: InputEvent) -> void:
	if event is InputEventJoypadMotion:
		if event.axis in [JOY_AXIS_LEFT_X, JOY_AXIS_LEFT_Y]:
			get_viewport().set_input_as_handled()


func _process(delta: float) -> void:
	var stick := Input.get_vector(
		"ui_left", "ui_right",
		"ui_up", "ui_down"
	)

	# reset when thumbstick is released
	if stick.length() < stick_threshold:
		previous_side = -1
		repeat_timer = 0.0
		return

	# determine movement direction
	var side: Side

	if abs(stick.x) > abs(stick.y):
		side = SIDE_RIGHT if stick.x > 0 else SIDE_LEFT
	else:
		side = SIDE_BOTTOM if stick.y > 0 else SIDE_TOP

	repeat_timer -= delta

	# initial movement
	if side != previous_side:
		move_focus(side)
		repeat_timer = initial_delay
		previous_side = side

	# repeated movement
	elif repeat_timer <= 0.0:
		move_focus(side)
		repeat_timer = repeat_delay


func move_focus(side: Side) -> void:
	var focused := get_viewport().gui_get_focus_owner()

	if not focused:
		return

	var neighbor := focused.find_valid_focus_neighbor(side)

	if neighbor:
		neighbor.grab_focus()
