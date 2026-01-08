extends CanvasLayer
class_name CrossFade

@onready var masking_animation: AnimationPlayer = $MaskingAnimation
# @onready var mask: ColorRect = $Mask

signal finished_masking

func start_masking() -> void:
	# mask.show()
	masking_animation.play("cover")

func stop_masking() -> void:
	masking_animation.play("unmask")
	# mask.hide()


func _on_masking_animation_animation_finished(anim_name: StringName) -> void:
	if anim_name == "cover":
		finished_masking.emit()
