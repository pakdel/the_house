extends Hotspot
class_name Door

var _has_door_knob : bool = false

@onready var door_knob_animation_player: AnimationPlayer = $"../DoorKnob/DoorKnobAnimationPlayer"
@onready var door_knob: Sprite2D = $"../DoorKnob"
#
#func _ready() -> void:
	#door_knob.hide()

func _activate() -> void:
	if _has_door_knob:
		SignalBus.request_show_message.emit("Should go to kitchen")
		SignalBus.request_room_change.emit("Rooms/Kitchen/Kitchen")
		#queue_free()
		return
	if Inventory.has(door_knob.name):
		_has_door_knob = true
		Inventory.remove(door_knob.name)
		door_knob_animation_player.play("RESET")
		#door_knob.show()
		SignalBus.request_show_message.emit("Now I can open the door.")
		return
	# Looking for the dor knob
	SignalBus.request_show_message.emit("Where is the door knob?")
	door_knob_animation_player.play("flash")
