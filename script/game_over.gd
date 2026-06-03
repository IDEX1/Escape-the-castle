extends Control

var pressed := false
func _input(event):
	if event.is_action_pressed("ui_accept") && pressed:
		get_tree().reload_current_scene()
