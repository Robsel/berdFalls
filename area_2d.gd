extends Area2D

@export var rock_scene   : PackedScene = preload("res://Rock.tscn")
@export var rock_count   : int         = 3
@export var spawn_radius : float       = 32.0
@export var min_speed    : float       = 150.0
@export var max_speed    : float       = 300.0
@export var min_spin_speed : float = -5.0   # radians/sec (negative → CCW)
@export var max_spin_speed : float =  5.0

var rng : RandomNumberGenerator

func _ready() -> void:
	rng = RandomNumberGenerator.new()
	rng.randomize()
	monitoring = true
	connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body: Node) -> void:
	if not body.is_in_group("Player"):
		return

	# pull the player's velocity (requires your player to expose a `velocity` property)
	var player_vel : Vector2 = Vector2.ZERO
	if "velocity" in body:
		player_vel = body.velocity

	for i in rock_count:
		var rock_root = rock_scene.instantiate() as Node2D
		if not rock_root:
			push_error("Rock.tscn root isn’t a Node2D!")
			return

		# spawn around the player
		var offset = Vector2(
			rng.randf_range(-spawn_radius, spawn_radius),
			rng.randf_range(-spawn_radius, spawn_radius)
		)
		rock_root.global_position = body.global_position + offset

		# give each RigidBody2D child both a burst and the player's velocity
		for child in rock_root.get_children():
			if child is RigidBody2D:
				var spin = rng.randf_range(min_spin_speed, max_spin_speed)
				var angle = deg_to_rad(rng.randf_range(60, 120))
				var burst_speed = rng.randf_range(min_speed, max_speed)
				var burst = Vector2(cos(angle), -sin(angle)) * burst_speed

				# final initial velocity = burst + player’s current velocity
				child.linear_velocity = burst + player_vel
				child.angular_velocity = spin

		get_tree().current_scene.add_child(rock_root)

	monitoring = false


func _on_gunmantrigge_area_entered(area: Area2D) -> void:
	pass # Replace with function body.
