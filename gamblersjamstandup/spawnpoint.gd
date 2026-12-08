#ENEMY SPAWN SCRIPT!!!!!! THIS JUST SPAWNS A NEW ENEMY WHERE THE SPAWNPOINT SITS, RN ITS ONLY WHEN YOU PRESS SPACE
#WALLAHI THIS GAME IS FUCKED
#IM NOT EVEN MUSLIM
#LARP MODE: ON 😎
extends Node2D

var enemyToSpawn = load("res://enemy.tscn")
var rand = RandomNumberGenerator.new()

func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("space"): #THIS IS TO BE REPLACED WITH THE SIGNAL TO SPAWN A NEW ENEMY
		var randInt = rand.randf_range(0.0, 100.0)
		print(randInt)
		if randInt >= 90.0 :
			add_sibling(enemyToSpawn.instantiate())
