extends State

func enter() -> void:
	if parent.buffer_timer.time_left != 0: transition_to.emit("jump"); return
	#animator.play("idle")

func physics_update(_delta : float) -> void:
	if parent.dir == 0:
		parent.velocity.x = move_toward(parent.velocity.x, 0, parent.Deceleration * _delta)
	check_floor()
