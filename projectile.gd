extends RigidBody2D

@export var lifetime : float = 5.0
@export var explosion_scene : PackedScene = preload("res://Explosion.tscn")

func _ready() -> void:


	# 2) Enable contact monitoring and limit it to 1 report
	contact_monitor = true
	max_contacts_reported = 1

	# 3) Connect the signal
	connect("body_entered", Callable(self, "_on_body_entered"))

	# 4) Auto‐free if nothing is hit
	await get_tree().create_timer(lifetime).timeout
	queue_free()

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("Platform"):
		# Spawn the one‐shot explosion
		var explosion = explosion_scene.instantiate()
		explosion.global_position = body.global_position
		get_tree().current_scene.add_child(explosion)

		# Remove both
		body.queue_free()
		queue_free()
