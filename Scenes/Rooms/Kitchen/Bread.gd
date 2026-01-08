extends Hotspot

func _activate() -> void:
	if Inventory.has(name):
		SignalBus.request_show_message.emit("C'est assez de pain!")
	else:
		Inventory.add(name)
		SignalBus.request_show_message.emit('Tu veux manger juste du pain? Tu ne veux pas de Nutella?')
