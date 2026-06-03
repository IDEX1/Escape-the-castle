extends Resource
class_name InventoryStructure

@export var Items :Array[Item]
signal  Updated
func insert(item:Item):
	for i in range(Items.size()):
		if Items[i] == null:
			Items[i] = item
			Updated.emit()
			return
