extends Hotspot

@onready var bread: Area2D = $"../Bread"

func _activate() -> void:
	if Inventory.has(bread.name):
		SignalBus.request_show_message.emit("On doit toaster le pain.")
	else:
		SignalBus.request_show_message.emit("Je ne vais pas le manger sans du pain.")
		#SignalBus.request_show_message.emit("I want to, but I will not eat the whole jar of chocolat!")
