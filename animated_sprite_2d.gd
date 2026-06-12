extends AnimatedSprite2D

@export var small_scale : Vector2 = Vector2.ONE
@export var big_scale   : Vector2 = Vector2(0.3, 0.3)

func _ready() -> void:
	# hook the signal so we know when the anim switches
	connect("animation_changed", Callable(self, "_on_animation_changed"))
	# apply initial scale
	_on_animation_changed(animation)

func _on_animation_changed(anim_name: String) -> void:
	# if you’ve named the oversized animation “big”:
	if anim_name == "barf":
		scale = big_scale
	else:
		scale = small_scale
