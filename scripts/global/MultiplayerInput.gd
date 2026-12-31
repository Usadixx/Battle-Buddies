
extends Node

## code based on https://github.com/matjlars/godot-multiplayer-input

var default_actions : Array = []
var device_actions : Dictionary = {}


func _init() -> void:
	initialize_input()

func initialize_input() -> void:
	InputMap.load_from_project_settings()
	default_actions = InputMap.get_actions().filter(func(action): return !is_ui_action(action))
	
	if !Input.joy_connection_changed.is_connected(_on_joy_connection_changed):
		Input.joy_connection_changed.connect(_on_joy_connection_changed)

func _on_joy_connection_changed(device : int, connected : bool):
	if connected: create_actions(device)
	else: delete_actions(device)

func create_actions(device : int):
	if device <= 0: return
	device_actions[device] = {}
	for action in default_actions:
		var new_action = str(device) + action
		var joypad_events = InputMap.action_get_events(action).filter(is_joypad_action)
		
		if joypad_events.size() > 0:
			if InputMap.has_action(new_action): return
			InputMap.add_action(new_action)
			device_actions[device][action] = new_action
			
			for event in joypad_events:
				var new_event = event.duplicate()
				new_event.device = device
				InputMap.action_add_event(new_action, new_event)

func delete_actions(device : int):
	if device > 0 and default_actions.has(device):
		for action in device_actions[device]:
			InputMap.erase_action(action)
		device_actions.erase(device)

func is_action_just_pressed(device : int, action : StringName, exact_match : bool = false):
	return Input.is_action_just_pressed(get_action_name(device, action), exact_match)

func is_action_pressed(device : int, action : StringName, exact_match : bool = false):
	return Input.is_action_pressed(get_action_name(device, action), exact_match)

func is_action_just_released(device : int, action : StringName, exact_match : bool = false):
	return Input.is_action_just_released(get_action_name(device, action), exact_match)

func get_axis(device : int, negative : StringName, positive : StringName):
	return Input.get_axis(get_action_name(device, negative), get_action_name(device, positive))

func get_action_name(device : int, action : StringName):
	if device >= 0 and device_actions.has(device) and device_actions[device].has(action):
		return device_actions[device][action]
	return action

func is_joypad_action(event : InputEvent) -> bool:
	return event is InputEventJoypadMotion or event is InputEventJoypadButton

func is_ui_action(action : StringName):
	return action.begins_with("ui_")
