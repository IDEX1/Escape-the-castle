extends CharacterBody2D
@onready var ball_animition = $ballAnimition
@export var ballSpeed :float = 0.5
@export var player :CharacterBody2D
@onready var sprite_2d = $Sprite2D
@onready var timer = %Timer
@export var GlobalPosition : Vector2 = position
#@onready var ball_explosion = $ballExplosion

var Direction : int = 1
var playerIn := false
const EPSILON = 0.0001
var player_position
var target_position
func _ready():
	ball_animition.play("ballIdle")

func _physics_process(delta):
	if playerIn && player != null:
		
		if player.position - position< Vector2.LEFT:
			Direction = -1
			sprite_2d.flip_h = true
		else:
			Direction = 1
			sprite_2d.flip_h = false
		player_position = player.position
		velocity = (player_position - position).normalized() * ballSpeed
		
		 
		if position.distance_to(player_position) > 3:
			move_and_slide()
			#look_at(player_position)
	elif position.distance_to(GlobalPosition) > EPSILON:
		rePosition()
	
			

func rePosition():
	if GlobalPosition - position < Vector2.LEFT:
		sprite_2d.flip_h = true
	else:
		sprite_2d.flip_h = false
	velocity = (GlobalPosition - position).normalized() * ballSpeed
	move_and_slide()

func _on_player_detecter_body_entered(body):
	#print("player in the box")
	if body.name == "player":
		ball_animition.play("attack")
		playerIn = true
		
func _on_player_detecter_body_exited(body):
	if body.name == "player" and timer != null :
		timer.start()

func _on_timer_timeout():
	ball_animition.play("ballIdle")
	playerIn = false
