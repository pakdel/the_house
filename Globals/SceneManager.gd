extends Node

const MESSAGE = preload("res://Scenes/Message/Message.tscn")
const CROSS_FADE = preload("res://Scenes/CrossFade.tscn")
const BACKGROUND_MUSIC = preload("res://Scenes/BackgroundMusic.tscn")

var _current_scene : Node = null
var _target_scene : String = ""

var _cross_fade : CrossFade

func _ready() -> void:
	_cross_fade = CROSS_FADE.instantiate()
	add_child(_cross_fade)
	_cross_fade.finished_masking.connect(finish_scene_transition)
	add_child(BACKGROUND_MUSIC.instantiate())
	
	SignalBus.request_room_change.connect(start_scene_transition)
	SignalBus.hotspot_hover_changed.connect(_on_hotspot_hover)

func start_scene_transition(target_scene: String) -> void:
	# Probably clicked on a Hotspot, and did not exit it. Let's reset the mouse pointer.
	_on_hotspot_hover(false)
	
	_target_scene = target_scene
	_cross_fade.start_masking()

func finish_scene_transition() -> void:
	# TODO Is this the best place to save?
	Inventory.save_inventory()
	var room_scene : Node = load("res://Scenes/%s.tscn" % [_target_scene]).instantiate()
	var msg : Message = MESSAGE.instantiate()
	room_scene.add_child(msg)
	SignalBus.request_show_message.connect(msg.set_message)
	
	# room_scene is a Node, not a PackedScene
	# get_tree().change_scene_to_packed(room_scene)
	
	get_tree().get_root().add_child(room_scene)
	#print("Current Scene %s" % [get_tree().current_scene])
	#if get_tree().current_scene:
		#print("Current Scene %s" % [get_tree().current_scene.name])
	#get_tree().current_scene.queue_free()
	if _current_scene:
		_current_scene.queue_free()
	_current_scene = room_scene
	_cross_fade.stop_masking()
	

## Updates the cursor shape based on hotspot hover state
func _on_hotspot_hover(is_hovering: bool) -> void:
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND if is_hovering else Input.CURSOR_ARROW)
