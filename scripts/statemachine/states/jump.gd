extends State

func enter() -> void:
	#animator.play("jump")
	parent.jumps -= 1
	parent.velocity.y = -parent.JumpVelocity

func physics_update(_delta : float) -> void:
	if parent.velocity.y > 0: transition_to.emit("fall")
	if parent.dir: parent.velocity.x = move_toward(parent.velocity.x, parent.Speed * parent.dir, parent.Acceleration * _delta)
	if parent.is_on_floor(): check_floor()
