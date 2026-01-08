extends CanvasLayer
class_name Message

@onready var label: Label = $MarginContainer/PanelContainer/Label


#var _text : String = "Message ..."
#
#func _init(text) -> void:
	#label.text = text
#
### Called when the node enters the scene tree for the first time.
#func _ready() -> void:
	#label.text = _text
##
##
### Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#label.text = _text

func set_message(text: String) -> void:
	#_text = text
	label.text = text
	show()
