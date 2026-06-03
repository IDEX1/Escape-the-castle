extends Control
@onready var sprite_2d = $CenterContainer/Panel/Sprite2D


func update(item :Item):
	if item:
		sprite_2d.texture = item.itemSprite
	else:
		return
