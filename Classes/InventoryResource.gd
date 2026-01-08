extends Resource

class_name InventoryResource

@export var _inventory : Array[String] = []


func add(item: String) -> void:
	if item in _inventory:
		print("%s is already in inventory" % [item])
		return
	_inventory.append(item)

func remove(item: String) -> void:
	if item not in _inventory:
		print("%s is not in inventory" % [item])
		return
	_inventory.erase(item)

func has(item: String) -> bool:
	return item in _inventory
