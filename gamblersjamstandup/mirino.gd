#THIS IS THE SCRIPT FOR MOUSE SHOOTING
#LIKE THE CURSOR CHANGES WHEN YOU LIKE SHOOT 
#MAYBE WE'LL MAKE IT LIKE YOUR AIM IS WORSE WHEN YOU SHOOT LIKE CSGO??? IDK

extends Node2D
@onready var mouseMotion = InputEventMouse

var mirino = load("res://mirino.png")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position =  get_global_mouse_position()
