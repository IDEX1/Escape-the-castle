extends CharacterBody2D
@export var Direction : int = 1
@export var flip : bool = false
@onready var animation_player = $AnimationPlayer
@onready var sprite_2d = $Sprite2D
@export var batSpeed : int = 30
func _ready():
	animation_player.play("runbat")
	sprite_2d.flip_h = flip
	velocity.x = batSpeed * Direction
	
	
func _physics_process(delta): 
	move_and_slide()
