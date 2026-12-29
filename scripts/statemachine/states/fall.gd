extends State

func enter() -> void:
	#animator.play("fall")
	pass

func physics_update(_delta : float) -> void:
	if parent.dir: parent.velocity.x = move_toward(parent.velocity.x, parent.Speed * parent.dir, parent.Acceleration * _delta)
	if parent.is_on_floor(): check_floor()
