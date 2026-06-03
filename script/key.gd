extends Area2D
var dir = -1
var speed_eff = 0.1 
var inc = 0
func _process(delta):
	$".".position.y += dir * speed_eff 
	inc = inc + 1  
	if inc >= 20 :
		dir = dir * -1
		inc = 0


func _on_body_entered(body):
	if body.name : 
		$keyPickUP.play()
		$".".hide()
		await get_tree().create_timer(0.7).timeout
		queue_free()
