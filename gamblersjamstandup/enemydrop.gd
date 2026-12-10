extends Node2D
#drop nemici here
#lets go
#Da un array con i nomi dei vari drop (che stanno sotto al nodo root) ne prendiamo uno a caso e lo mettiamo visibile (oppure instanziamo solo quello che droppa)

@onready var drop1 = $MeshInstance2D
@onready var drop2 = $MeshInstance2D2
@onready var drop3 = $MeshInstance2D3
@onready var drop4 = $MeshInstance2D4
var rand = randi_range(1, 4)
var array = [drop1, drop2, drop3, drop4]
func _ready() -> void:
	drop1.visible = false
	drop2.visible = false 
	drop3.visible = false
	drop4.visible = false
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("f"):
		rand = randi_range(1, 4)
	drop1.visible = rand == 1
	drop2.visible = rand == 2
	drop3.visible = rand == 3
	drop4.visible = rand == 4
