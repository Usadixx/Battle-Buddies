extends State

func enter() -> void:
	#animator.play("move")
	pass

func physics_update(_delta : float) -> void:
	if parent.dir != 0:
		parent.velocity.x = move_toward(parent.velocity.x, parent.Speed * parent.dir, parent.Acceleration * _delta)
	check_floor()
