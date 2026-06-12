extends Area2D

@export var sprite_scene: PackedScene
@export var spawn_offset := Vector2.ZERO

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("Player"):  # Optional: prüfe ob wirklich der Spieler
		var sprite = sprite_scene.instantiate()
		get_tree().current_scene.add_child(sprite)
		sprite.global_position = global_position + spawn_offset
