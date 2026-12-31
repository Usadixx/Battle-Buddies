extends Node

@export var Player : PackedScene
@onready var players_node: Node = %Players

func _ready() -> void:
	for device in Input.get_connected_joypads():
		add_player(device)

func add_player(device : int):
	var new_player : Character = Player.instantiate()
	players_node.add_child(new_player)
	new_player.global_position += Vector2(randf_range(1, 100),randf_range(1, 100))
	new_player.device = device
