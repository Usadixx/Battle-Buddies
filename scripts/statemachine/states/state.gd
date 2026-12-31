extends Node
class_name State

signal transition_to(state : String)

@export var Jump : State
@export var Action : State

var machine : StateMachine
var parent : Character
var animator : AnimationPlayer

func enter() -> void: pass
func exit() -> void: pass
func update(_delta : float) -> void: pass
func physics_update(_delta : float) -> void: pass
func handle_input(_event : InputEvent) -> void: basic_states(_event)

func basic_states(event : InputEvent):
	if MultiplayerInput.is_action_just_pressed(parent.device, "jump") and parent.buffer_timer.is_stopped() and parent.jumps == 0: parent.buffer_timer.start()
	if MultiplayerInput.is_action_just_pressed(parent.device, "jump") and Jump and parent.jumps > 0: transition_to.emit(Jump.name)
	if !parent.grab_parent:
		if MultiplayerInput.is_action_just_pressed(parent.device, "action") and parent.grab_ray.is_colliding() and Action: transition_to.emit(Action.name)
	else:
		if MultiplayerInput.is_action_just_pressed(parent.device, "action"): transition_to.emit("throw")

func check_floor():
	parent.jumps = parent.JumpAmount
	if parent.is_on_floor():
		if parent.dir != 0: transition_to.emit("move")
		else: transition_to.emit("idle")
	else:
		transition_to.emit("fall")
