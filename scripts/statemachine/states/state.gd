extends Node
class_name State

signal transition_to(state : String)

var machine : StateMachine
var parent : Character
var animator : AnimationPlayer

func enter() -> void: pass
func exit() -> void: pass
func update(_delta : float) -> void: pass
func physics_update(_delta : float) -> void: pass
func handle_input(_event : InputEvent) -> void: pass

func check_floor():
	parent.jumps = parent.JumpAmount
	if parent.is_on_floor():
		if parent.dir != 0: transition_to.emit("move")
		else: transition_to.emit("idle")
	else:
		transition_to.emit("fall")
