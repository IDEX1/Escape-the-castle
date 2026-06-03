extends Label


func _process(delta) -> void:
	set_text("%d" % Engine.get_frames_per_second())
