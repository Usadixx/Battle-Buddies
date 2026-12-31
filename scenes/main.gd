extends Node

@export var Player : PackedScene
@export_range(0,8) var MaxPlayers : int = 4

@onready var spawnpoints: Node2D = %Spawnpoints
@onready var players: Node = $Players

var current_players : Dictionary = {}

func _ready() -> void:
	if !Input.joy_connection_changed.is_connected(joypad_connection_changed):
		Input.joy_connection_changed.connect(joypad_connection_changed)

func joypad_connection_changed(device : int, connected : bool):
	if connected: add_player(device)
	else: erase_player(device)

func add_player(device : int):
	var new_player : Character = Player.instantiate()
	new_player.device = device
	new_player.name = str(device)
	players.add_child(new_player)
	current_players[device] = new_player
	new_player.global_position = spawnpoints.get_child(device).global_position

func erase_player(device : int):
	current_players[device].queue_free()
	current_players.erase(device)
