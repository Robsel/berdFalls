# res://GameOver.gd
extends Control

func _ready() -> void:
	# Make this UI process input even when the tree is paused
	process_mode = Node.PROCESS_MODE_WHEN_PAUSED

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		# 1) Un-pause the game
		get_tree().paused = false
		# 2) Remove the Game Over UI
		queue_free()
		# 3) Trigger your respawn on the main scene
		var main = get_tree().current_scene
		if main.has_method("_respawn"):
			main._respawn()
