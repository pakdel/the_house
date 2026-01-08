extends Hotspot

func _activate() -> void:
	SignalBus.request_show_message.emit("Tu mange de chocolat cuit?")
