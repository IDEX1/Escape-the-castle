extends CharacterBody2D
#@onready var pause = $"../gameOver_Camera2D/pause"
#@onready var you_dont_havekey = $"../CanvasLayer/Panel/YouDontHavekey"
#@onready var game_over = $"../CanvasLayer/Panel/gameOver"
@export var MaxHealth :int = 3
@export var game_over :Control 
@export var you_dont_havekey :Control 
@export var knockbackPower :int = 10
@export var  PlayerDamaged :Control
@onready var effect_blink = $EffectBlink
@onready var timer = $Timer

var CurrentHealth = MaxHealth 
var killed = false
const SPEED = 100.0
const JUMP_VELOCITY = -200.0
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var padJump = -350
var on_ladder  = false 
var Speed_ladder_climb = 1.3
var have_key := false
var behinedLadder = false

func _ready():
	effect_blink.play("RESET")
func _physics_process(delta):
	if (Input.is_action_pressed("ui_up") or Input.is_action_pressed("ui_down")) and on_ladder:
		velocity.y =0
	
	if is_visible():
		if not is_on_floor() && !on_ladder && !behinedLadder:
			velocity.y += gravity * delta
		

		if Input.is_action_just_pressed("ui_accept") and is_on_floor() and !on_ladder:
			velocity.y = JUMP_VELOCITY
			$AnimationPlayer.play("idle")
			$AnimationPlayer.play("jump")
			$jumpSound.play()
		var direction = Input.get_axis("ui_left", "ui_right")
		if direction:
			velocity.x = direction * SPEED
			
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
		if velocity.x && !velocity.y && !on_ladder:
			$AnimationPlayer.play("run")
			if velocity.x < 0 :
				$Sprite2D.flip_h = true
			else:
				$Sprite2D.flip_h = false
			
		if !velocity :
			$AnimationPlayer.play("idle")
		if Input.is_action_pressed("ui_up") && on_ladder:
			$AnimationPlayer.play("on_ladder")
			position.y -=  Speed_ladder_climb
			#velocity.y = -Speed_ladder_climb
		if Input.is_action_pressed("ui_down") && on_ladder:
			$AnimationPlayer.play("on_ladder")
			#velocity.y = Speed_ladder_climb
			position.y += Speed_ladder_climb
		if (!Input.is_action_pressed("ui_up") and !Input.is_action_pressed("ui_down")) and on_ladder:
			$AnimationPlayer.play("idle")
			velocity.y += 0.5
		 
		move_and_slide()


func kill():
		$"../dethSound".play()
		PlayerDamaged.HealthUpdater(0)
		$Camera2D.enabled = false
		#$"../gameOver_Camera2D".set_position($Camera2D.get_target_position())
		#$"../gameOver_Camera2D".enabled =true
		
		game_over.show()
		hide()
		await get_tree().create_timer(1.4).timeout
		game_over.pressed = true
		queue_free()


func _on_doorladder_cheack_body_entered(body):

	if body.name == "TileMap_water":
		
		#await get_tree().create_timer(1.4).timeout
		kill()
	if body.name == "ladder":
		gravity = 0
		on_ladder = true
	if body.name == "door" && have_key:
		get_tree().change_scene_to_file("res://scene/level_2.tscn")
	elif body.name == "door" && !have_key:
		#$"../gameOver_Camera2D/YouDontHavekey".position = $Camera2D.get_target_position()
		you_dont_havekey.show()



func _on_doorladder_cheack_body_exited(body):
	if you_dont_havekey.is_visible():
		you_dont_havekey.set_visible(false)

	if body.name == "ladder":
		gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
		on_ladder = false







func _on_doorladder_cheack_area_entered(area):
	if area.name == "key":
		have_key = true
		print("i have key")




func _on_enemies_det_body_entered(body):
	if !killed:
		
		$playerHeath.play()
		CurrentHealth -= 1
		if CurrentHealth <= 0 && !killed:
			killed = true
			#CurrentHealth = MaxHealth
			kill()
		knockback(body.Direction * 50)
		body.queue_free()
		PlayerDamaged.HealthUpdater(CurrentHealth)
		effect_blink.play("playerHurt")
		timer.start()
		await timer.timeout
		effect_blink.play("RESET")
		
		
func knockback(enimyVelocity):
	if velocity.x != 0:
		var DirectionKnockback = -velocity.x * knockbackPower 
		velocity.x = DirectionKnockback
	else:
		var DirectionKnockback = enimyVelocity * knockbackPower 
		velocity.x = DirectionKnockback
	move_and_slide()
