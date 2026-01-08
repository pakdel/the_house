extends Hotspot
class_name Teddy

var _has_crown : bool = true
@onready var teddy: Sprite2D = $Teddy
@onready var king_teddy: Sprite2D = $KingTeddy
@onready var door_knob: Sprite2D = $"../DoorKnob"

func _activate() -> void:
	if not _has_crown:
		print("Teddy does not have a crown. Should have been disabled!")
		return
	
	SignalBus.request_show_message.emit("I am borrowing your crown King Teddy!")
	Inventory.add(door_knob.name)
	_has_crown = false
	disable()
	teddy.show()
	king_teddy.hide()
	
