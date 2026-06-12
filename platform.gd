extends StaticBody2D

@export var free_distance : float = 2000.0  # how far from the player before freeing

# this will be assigned by the spawner
var player: Node2D

func _ready() -> void:
	# make sure _process() runs every frame
	set_process(true)

func _process(delta: float) -> void:
	if not player:
		return
	# if the platform is farther than free_distance from the player, remove it
	if global_position.distance_to(player.global_position) > free_distance:
		queue_free()
