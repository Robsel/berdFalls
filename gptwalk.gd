# res://Player.gd
extends CharacterBody2D

@export var max_speed         : float        = 600.0
@export var accelhor         : float        = 800.0
@export var drag             : float        = 300.0
@export var gravity          : float        = 4200.0
@export var jump             : float        = 600.0

@export var projectile_scene : PackedScene  = preload("res://Projectile.tscn")
@export var projectile_speed : float        = 800.0
@export var projectile_offset: float        = 80.0

@export var gameover_scene   : PackedScene  = preload("res://GameOver.tscn")
var _gameover_ui             : Control      = null

@onready var sprite          : AnimatedSprite2D = $AnimatedSprite2D

var start_position           : Vector2


func _ready() -> void:
	start_position = global_position
	sprite.connect("animation_finished", Callable(self, "_on_anim_done"))
	sprite.play("main")

func _respawn() -> void:
	global_position = start_position
	velocity = Vector2(0, 400)

func _show_game_over() -> void:
	# 1) Reset the player
	_respawn()
	# 2) Instantiate & add the UI
	_gameover_ui = gameover_scene.instantiate() as Control
	get_tree().current_scene.add_child(_gameover_ui)
	# 3) Pause everything
	get_tree().paused = true

func _check_platform_collisions() -> void:
	for i in range(get_slide_collision_count()):
		var col = get_slide_collision(i)
		var body = col.get_collider()
		if body and body.is_in_group("Platform"):
			_show_game_over()
			return

func _spawn_projectile() -> void:
	var projectile = projectile_scene.instantiate() as RigidBody2D
	projectile.global_position = global_position + Vector2(0, projectile_offset)
	projectile.linear_velocity = velocity + Vector2(0, projectile_speed)
	get_tree().current_scene.add_child(projectile)

func _on_anim_done() -> void:
	sprite.play("main")

func _physics_process(delta: float) -> void:
	var input_dir = Input.get_action_strength("right") - Input.get_action_strength("left")

	if Input.is_action_just_pressed("shoot"):
		_spawn_projectile()
		sprite.play("goo")

	if input_dir != 0:
		velocity.x = clamp(velocity.x + input_dir * accelhor * delta, -max_speed, max_speed)
	else:
		velocity.x = move_toward(velocity.x, 0, drag * delta)

	velocity.y += gravity * delta
	if Input.is_action_just_pressed("jump"):
		velocity.y = -jump

	move_and_slide()
	_check_platform_collisions()
