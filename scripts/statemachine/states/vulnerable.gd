extends State

func enter() -> void:
	#animator.play("vulnerable")
	parent.has_gravity = false

func exit() -> void:
	parent.grabbed_by = null
	parent.has_gravity = true

func update(_delta : float) -> void:
	if !parent.grabbed_by: return
	parent.global_position = parent.grabbed_by.grab_position.global_position
