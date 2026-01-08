extends Control

func _on_button_pressed() -> void:
	SignalBus.request_room_change.emit("Rooms/Bedroom/Bedroom")
	queue_free()
