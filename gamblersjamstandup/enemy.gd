extends CharacterBody2D
#This is the script for evnetual enemies. I believe i will have to make different enemies, but a base is always good.
#All this does is it points the RayCast towards the player and lerps to him (haha larp)
#sudo pacman -S autolarpmode
@onready var rayc = $RayCast2D
@onready var player = $"../player"
@onready var scene = load("res://enemy.tscn")
func ready():
	pass


func _physics_process(delta: float) -> void:
	rayc.look_at(player.get_position())
	position = lerp(self.get_position(), player.get_position(), 0.01)
