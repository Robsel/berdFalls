# GameOverDisplay.gd
# Godot 4.4.1

extends Node

var _game_over_label: Label

func show_game_over() -> void:
	if _game_over_label == null:
		# Create the Label
		_game_over_label = Label.new()
		_game_over_label.text = "Game Over\nCONGRATULATIONS"
		# Center the text horizontally and vertically


		# Make the Label fill the entire viewport
		_game_over_label.anchor_left   = 0.0
		_game_over_label.anchor_top    = 0.0
		_game_over_label.anchor_right  = 1.0
		_game_over_label.anchor_bottom = 1.0
		_game_over_label.margin_left   = 0
		_game_over_label.margin_top    = 0
		_game_over_label.margin_right  = 0
		_game_over_label.margin_bottom = 0

		# Optional: bump up the font size (requires a DynamicFont resource)
		# var df = DynamicFont.new()
		# df.font_data = load("res://fonts/YourFont.ttf")
		# df.size = 64
		# _game_over_label.add_theme_font_override("font", df)

		add_child(_game_over_label)

	_game_over_label.visible = true
