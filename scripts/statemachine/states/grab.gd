extends State

@onready var grab_stun: Timer = %GrabStun
var tween : Tween

func enter() -> void:
	#animator.play("grab")
	parent.grab_parent = parent.grab_ray.get_collider()
	if !parent.grab_parent.is_in_group("Grabbable"): return
	tween = create_tween()
	grab_stun.start()
	parent.can_move = false
	parent.grab_parent.grabbed_by = parent
	parent.grab_parent.transition_to.emit("vulnerable")
	tween.tween_property(parent.grab_parent, "global_position", parent.grab_position.global_position, grab_stun.wait_time - 0.15)

func _on_grab_timeout() -> void:
	parent.can_move = true
	check_floor()
