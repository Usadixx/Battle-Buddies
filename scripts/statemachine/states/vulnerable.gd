extends State

func enter() -> void:
	animator.play("vulnerable")
	parent.set_collision_layer_value(2, false)
	parent.has_gravity = false

func exit() -> void:
	parent.set_collision_layer_value(2, true)
	parent.grabbed_by = null
	parent.has_gravity = true

func handle_input(_event : InputEvent) -> void:
	if MultiplayerInput.is_action_just_pressed(parent.device, "jump"):
		parent.grabbed_by.grab_parent = null
		transition_to.emit("jump")

func update(_delta : float) -> void:
	if !parent.grabbed_by or parent.grabbed_by.tween.is_running(): return
	parent.global_position = parent.grabbed_by.grab_position.global_position
