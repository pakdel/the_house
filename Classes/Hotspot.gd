extends Area2D

class_name Hotspot

@export var enabled: bool = true

func _ready() -> void:
	# Ensure we can pick up input events
	input_pickable = true
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)

## Handles input events on the hotspot area
func _input_event(viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if not enabled:
		return
	
	# Check if input was already handled by a higher priority hotspot
	if viewport.is_input_handled():
		return
		
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		viewport.set_input_as_handled() # Consume the event so underlying hotspots don't react
		_activate()

# TODO IDK how to make an abstract or interface method
func _activate() -> void:
	pass

## Emits hover signal when mouse enters
func _on_mouse_entered() -> void:
	if enabled:
		SignalBus.hotspot_hover_changed.emit(true)

## Emits hover signal when mouse exits
func _on_mouse_exited() -> void:
	SignalBus.hotspot_hover_changed.emit(false)

func disable() -> void:
	enabled = false
	SignalBus.hotspot_hover_changed.emit(false)
