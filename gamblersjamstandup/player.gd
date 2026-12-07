extends CharacterBody2D

@onready var rayc = $RayCast2D
@onready var aim = $"../mirino"
const SPEED = 300.0
const JUMP_VELOCITY = -400.0

func ready():
	pass


func _physics_process(delta: float) -> void:
	rayc.look_at(aim.get_position())
	if Input.is_action_just_pressed("space"):
		pass
		#Alhamdilullah we will add dash
		
	var direction := Input.get_axis("left", "right") #left right movement
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	var direction1 := Input.get_axis("up", "down") #up down movement
	if direction1:
		velocity.y = direction1 * SPEED
	else:
		velocity.y = move_toward(velocity.y, 0, SPEED)

	move_and_slide()
