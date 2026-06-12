extends Area2D

# Adjust this path to wherever your GameOverDisplay node lives
@onready var game_over_display = get_node("/root/GameRoot/GameOverDisplay")

func _on_KillZone_body_entered(body: Node) -> void:
	# You can add checks here if you only want to kill the player:
	# if body.is_in_group("Player"):
	game_over_display.show_game_over()
