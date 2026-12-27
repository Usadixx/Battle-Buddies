extends Node
class_name State

signal transition_to(state : String)

var machine : StateMachine
var parent : Node2D
var animator : AnimationPlayer

func enter() -> void: pass
func exit() -> void: pass
func update(_delta : float) -> void: pass
func physics_update(_delta : float) -> void: pass
func handle_input(_event : InputEvent) -> void: pass
