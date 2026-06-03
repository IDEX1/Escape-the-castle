extends Panel

@onready var sprite_2d = $Sprite2D
@onready var hurth_blink = $hurthBlink
@onready var timer = $Timer

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

func update(Change : bool):
	if Change:
		sprite_2d.frame = 15
		hurth_blink.play("hearthBlink")
		timer.start()
		await timer.timeout
		hurth_blink.play("RESET")
	else:
		sprite_2d.frame = 0
