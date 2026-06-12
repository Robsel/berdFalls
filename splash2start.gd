extends TextureRect

@export var StartScene: PackedScene = preload("res://Startscreen.tscn")
@onready var fade_rect: ColorRect = $FadeRect

func _ready():
	await get_tree().create_timer(1.0).timeout
	await fade_to_white()
	get_tree().change_scene_to_packed(StartScene)

func fade_to_white() -> void:
	var tween := create_tween()
	tween.tween_property(
		fade_rect,
		"color:a",
		1.0,
		1.0
	).set_trans(Tween.TRANS_LINEAR).set_ease(Tween.EASE_IN_OUT)
	await tween.finished
