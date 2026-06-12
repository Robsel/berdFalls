extends Button



func _ready():
	self.pressed.connect(_on_button_pressed)


func _on_button_pressed():
	self.visible = false  # hide the button
	get_tree().change_scene_to_file("res://Startscreen.tscn")
