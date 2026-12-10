#Questa (spero funzioni) è una versione dello spawnpoint, dove spero di riuscire a fare che, a random, spawna qua dentro. 
#Sarebbe oro se potessimo fare un'area dove sta il giocatore, e non possono spawnare la dentro.
#THIS TAKES A SNIPPET OF CODE FROM https://forum.godotengine.org/t/how-to-spawn-something-inside-a-node-like-area2d/141567
#THANK GOD FOR FORUMS
extends Area2D


@export var enemy_scene: PackedScene
@onready var spawn_shape: CollisionShape2D = $CollisionShape2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func spawn_enemy() -> void:
	var rectangle := spawn_shape.shape as RectangleShape2D
	var half_size := rectangle.size * 0.5

	var enemy := enemy_scene.instantiate() as Node2D
	get_tree().current_scene.add_child(enemy)

	var random_point := Vector2(
		randf_range(-half_size.x, half_size.x),
		randf_range(-half_size.y, half_size.y)
 )
	enemy.global_position = spawn_shape.to_global(random_point)
