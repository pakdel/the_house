extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalBus.request_show_message.emit("Let's Have a chocolate spread. Yum!")
