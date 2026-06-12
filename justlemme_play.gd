extends Button

@onready var video_player = get_node("../VideoStreamPlayer")
@export var mainScene : PackedScene = preload("res://maingame.tscn")


func _ready():
	self.pressed.connect(_on_button_pressed)
	video_player.finished.connect(_on_video_finished)
	video_player.visible = false
	video_player.autoplay = false

func _on_button_pressed():
		get_node("/root/StartupMusic").queue_free()
		self.visible = false
		video_player.visible = true
		video_player.play()

func _on_video_finished():
	var tree = get_tree()
	if tree == null:
		push_warning("Tree is null in _on_video_finished — node was removed early")
		return
	tree.change_scene_to_packed(mainScene)
