## Global signal bus for event communication

extends Node

@warning_ignore("unused_signal")
signal request_room_change(target_room_id: StringName)

@warning_ignore("unused_signal")
signal request_show_message(text: String)

@warning_ignore("unused_signal")
signal hotspot_hover_changed(is_hovering: bool)
