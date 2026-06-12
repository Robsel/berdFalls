extends ColorRect

@export var audio_scene: PackedScene = preload("res://startupmusic.tscn")

func _ready() -> void:
	var music := audio_scene.instantiate()
	get_tree().root.add_child(music)
	print_tree()
	music.name = "StartupMusic"
