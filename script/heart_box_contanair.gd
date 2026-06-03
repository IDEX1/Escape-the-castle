extends HBoxContainer

var scene = preload("res://scene/heart.tscn")
@export var Player : CharacterBody2D
var tabHearth := []
func _ready():
	var MaxHealth  = Player.MaxHealth
	for i in range(MaxHealth):
		var hearth = scene.instantiate()
		tabHearth.append(hearth)
		add_child(hearth)



func HealthUpdater(CurrentHealth):
	var hearth = get_children()
	
	for i in range(CurrentHealth):
		hearth[i].update(false)
	for i in range(CurrentHealth,hearth.size()):
		hearth[i].update(true)
	
	
