extends Node2D    # PlatformSpawner is a Node2D under the Player

@export var platform_scene : PackedScene = preload("res://Platform.tscn")

@export var min_x          : float = -600.0   # min horizontal offset under player
@export var max_x          : float = 600.0   # max horizontal offset under player

@onready var timer : Timer = $Timer
var rng = RandomNumberGenerator.new()

func _ready() -> void:
	rng.randomize()
	timer.connect("timeout", Callable(self, "_on_SpawnTimer_timeout"))
	timer.start()

func _on_SpawnTimer_timeout() -> void:
	var plat = platform_scene.instantiate() as StaticBody2D
	# give it the same global X as the player + random Y offset
	var x_off = rng.randf_range(min_x, max_x)
	plat.global_position = Vector2(
		global_position.x + x_off,  # spawner is child of player, so this X == player X
		global_position.y
	)

	# assign the player reference so the platform can free itself
	plat.player = get_parent()  # the spawner’s parent is the Player node

	# add it into the scene root so it collides & isn’t parented under the player
	get_tree().current_scene.add_child(plat)
