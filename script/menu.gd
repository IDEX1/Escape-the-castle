extends Control
var custom_cursor = load("res://assest/cursor.png")

func _ready():
	pass

func _on_quit_button_mouse_entered():
	Input.set_custom_mouse_cursor(custom_cursor)
	$MouseEnterd.play()


func _on_quit_button_pressed():
	
	get_tree().quit()


func _on_start_button_pressed():
	get_tree().change_scene_to_file("res://scene/world.tscn")


func _on_start_button_mouse_entered():
	Input.set_custom_mouse_cursor(custom_cursor)
	$MouseEnterd.play()


func _on_start_button_mouse_exited():
	Input.set_custom_mouse_cursor(null)


func _on_quit_button_mouse_exited():
	Input.set_custom_mouse_cursor(null)
