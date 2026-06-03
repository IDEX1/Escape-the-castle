extends Area2D
var padJump = -350

func _on_body_entered(body):
	if body.name == "player":
		$StaticBody2D/CollisionShape2D.get_shape().size.y = 3
		body.velocity.y = padJump
		$Sprite2D.set_frame(8) 



func _on_body_exited(body):
	if body.name == "player":
		$Sprite2D.set_frame(0)
