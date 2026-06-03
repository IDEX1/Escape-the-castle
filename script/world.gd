extends Node2D

@export var pause :Control

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	pause.resume.connect(resume)
	
func _input(event):
	if event.is_action_pressed("ech") :
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		pausseScreen(true)


func pausseScreen(paussed):
	get_tree().paused = paussed
	pause.show()
	

func resume():
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	get_tree().paused = false
	pause.hide()





func _on_trash_body_entered(body):
	print(body.name + " to trash")
	body.queue_free()
