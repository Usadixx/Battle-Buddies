extends State

func enter() -> void:
	var throw_height = clamp(parent.velocity.y, 25, 130)
	var throw_distance = clamp(parent.velocity.x, 100, 485)
	#animator.play("throw")
	parent.grab_parent.has_gravity = true
	parent.grab_parent.machine.current_state.check_floor()
	parent.grab_parent.velocity = Vector2((parent.ThrowPower * throw_distance / 95) * parent.face_dir, -(throw_height / 1.095))
	check_floor()
