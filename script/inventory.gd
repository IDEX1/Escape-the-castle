extends Control
var isOpen = false
@onready var slots: Array = $TextureRect.get_children()
@onready var playerInventory : InventoryStructure = preload("res://data/item_/playerinventory.tres")



func _ready():
	visible = false
	playerInventory.Updated.connect(update)
	update()
	
func _input(event):
	showInventory(event)
	
	
func showInventory(event):
	if event.is_action_pressed("inventory") and !isOpen:
		show()
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		isOpen = true
	elif event.is_action_pressed("inventory") and isOpen:
		hide()
		Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
		isOpen = false
		
		
		
func update():
	for i in range(min(slots.size(),playerInventory.Items.size())):
		slots[i].update(playerInventory.Items[i])
func clear():
	slots.clear()
	
