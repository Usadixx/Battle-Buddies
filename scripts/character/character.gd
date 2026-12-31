extends CharacterBody2D
class_name Character

signal transition_to(state : String)

@export_category("Stats")
@export var Speed : float = 115
@export var Acceleration : float = 450
@export var Deceleration : float = 600
@export var JumpVelocity : float = 265
@export var JumpAmount : int = 1
@export var ThrowPower : float = 350
@export var Gravity : float = 600
@export_category("Local")
@export_range(0, 7) var device : int = 0

@onready var sprite: Sprite2D = %Sprite
@onready var machine: StateMachine = %StateMachine
@onready var buffer_timer: Timer = %JumpBuffer
@onready var grab_ray: RayCast2D = %GrabRay
@onready var grab_position: Marker2D = %GrabPosition

var grab_parent = null
var grabbed_by : Character = null
var tween : Tween

var can_move : bool = true
var can_face : bool = true
var has_gravity : bool = true

var jumps : int = 1
var dir : int = 0
var face_dir : int = 1

func _ready() -> void:
	jumps = JumpAmount

func _physics_process(delta: float) -> void:
	if can_face: sprite.flip_h = face_dir < 0
	if !is_on_floor() and has_gravity: apply_gravity(delta)
	if can_move: move_and_slide()

func _unhandled_input(_event: InputEvent) -> void:
	if !can_move: return
	var input_dir = MultiplayerInput.get_axis(device, "left", "right")
	dir = sign(input_dir)
	if dir != 0: face_dir = dir

func apply_gravity(delta : float):
	velocity.y += Gravity * delta
