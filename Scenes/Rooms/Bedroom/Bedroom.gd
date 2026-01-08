extends Node2D

@onready var door_knob: Sprite2D = $DoorKnob

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#door_knob.hide()
	door_knob.modulate.a = 0
	SignalBus.request_show_message.emit("I am hungry. Let's go to the kitchen for a snack.")

#
## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass
