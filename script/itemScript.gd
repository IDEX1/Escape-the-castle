extends Area2D
@export var itemResource : Item 
@onready var inventory  = preload("res://data/item_/playerinventory.tres")

func _on_body_entered(body):
	if body.name == "player":
		inventory.insert(itemResource)
		queue_free()
	else: return
