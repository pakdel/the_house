extends Node

const INVENTORY_PATH = "user://inventory.tres"
var _inventory : InventoryResource

func _ready() -> void:
	load_inventory()

func load_inventory() -> void:
	if ResourceLoader.exists(INVENTORY_PATH):
		_inventory = ResourceLoader.load(INVENTORY_PATH)
	if not _inventory:
		_inventory = InventoryResource.new()

func save_inventory() -> void:
	ResourceSaver.save(_inventory, INVENTORY_PATH)

func add(item: String) -> void:
	_inventory.add(item)

func remove(item: String) -> void:
	_inventory.remove(item)

func has(item: String) -> bool:
	return _inventory.has(item)
