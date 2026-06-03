extends CharacterBody2D
@export var nodeD :Marker2D
@export var nodeG :Marker2D


@export var speed : int = 20
const epsilon = 0.5

var Dir = false
func _ready():
	nodeD.position.y = position.y
	nodeG.position.y = position.y
	
func _physics_process(delta):
	Move(delta)



func Move(delta):
	if position.distance_to(nodeD.position)  < epsilon:
		Dir = true
	if position.distance_to(nodeG.position) < epsilon:
		Dir = false
	if Dir:
		#print("iam moving to nodeD")
		position = position.move_toward(nodeG.position,speed * delta)
	if !Dir:
		#print("iam moving to nodeG")
		position = position.move_toward(nodeD.position,speed * delta)
