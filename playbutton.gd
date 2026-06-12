extends Button

@onready var video_player = get_node("../VideoStreamPlayer")  # assu
@export var mainScene : PackedScene = preload("res://maingame.tscn")
#sanitycheck for github
func _ready():
	self.pressed.connect(_on_button_pressed)
	video_player.finished.connect(_on_video_finished)
	video_player.visible = false  # start hidden
	video_player.autoplay = false  # just to be sure

func _on_button_pressed():
	self.visible = false  # hide the button
	video_player.visible = true  # show video player
	video_player.play()

func _on_video_finished():
	get_tree().change_scene_to_packed(mainScene)
