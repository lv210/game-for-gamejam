#THIS IS THE SCRIPT FOR MOUSE SHOOTING
#LIKE THE CURSOR CHANGES WHEN YOU LIKE SHOOT 
#MAYBE WE'LL MAKE IT LIKE YOUR AIM IS WORSE WHEN YOU SHOOT LIKE CSGO??? IDK

extends Node2D
@onready var mouseMotion = InputEventMouse
@onready var player = $"../player"
@onready var crosshairBig = $mirino

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position =  get_global_mouse_position()
	scale_self()
func scale_self():
	var playerPos = player.get_position()
	crosshairBig.scale = Vector2((global_position.distance_to(playerPos) * 0.0005) + 0.25, (global_position.distance_to(playerPos) * 0.0005) + 0.25)
