extends Area2D
var padJump = -350
@onready var sprite_2d_2 = $Sprite2D2

func _on_body_entered(body):
	if body.name == "player":
		$StaticBody2D/CollisionShape2D.get_shape().size.y = 10.5
		body.velocity.y = padJump
		hide()
		sprite_2d_2.show()



func _on_body_exited(body):
	if body.name == "player":
		sprite_2d_2.hide()
		show()
