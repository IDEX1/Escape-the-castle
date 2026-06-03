extends Control


signal resume
@onready var mouse_enterd = $MouseEnterd
var custom_cursor = load("res://assest/cursor.png")
var muted = false


func _on_resume_pressed():
	resume.emit()


func _on_resume_mouse_entered():
	Input.set_custom_mouse_cursor(custom_cursor)
	mouse_enterd.play()


func _on_menu_pressed():
	if get_tree().paused :
		get_tree().paused = false
	get_tree().change_scene_to_file("res://scene/menu.tscn")


func _on_menu_mouse_entered():
	Input.set_custom_mouse_cursor(custom_cursor)
	mouse_enterd.play()


func _on_quit_pressed():
	get_tree().quit()


func _on_quit_mouse_entered():
	Input.set_custom_mouse_cursor(custom_cursor)
	mouse_enterd.play()


func _on_resume_mouse_exited():
	Input.set_custom_mouse_cursor(null)


func _on_menu_mouse_exited():
	Input.set_custom_mouse_cursor(null)


func _on_quit_mouse_exited():
	Input.set_custom_mouse_cursor(null)


func _on_button_mouse_entered():
	Input.set_custom_mouse_cursor(custom_cursor)
	mouse_enterd.play()


func _on_button_pressed():
	muted = !muted
	_on_Volume_pressed()
	
	
func _on_Volume_pressed():
	var bus_idx = AudioServer.get_bus_index("Master")
	AudioServer.set_bus_mute(bus_idx, muted)
