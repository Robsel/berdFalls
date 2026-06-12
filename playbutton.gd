extends Button

@onready var video_player = get_node("../VideoStreamPlayer")
@export var mainScene : PackedScene = preload("res://maingame.tscn")
@onready var timer_label = $timer


# Colour cycling
var hue : float = 0.0

# Count‑up timer variables
var runtime_timer : Timer = null
var current_offset : float = 0.0
var is_waiting : bool = false
var loop_end_time : float = 145.4  # fallback; will be overwritten by the music's LOOP_END_TIME

func _process(delta: float) -> void:
	# Cycle hue continuously (0 to 1 wraps around)
	hue += delta * 0.3   # speed of colour change
	if hue >= 1.0:
		hue -= 1.0
	var color = Color.from_hsv(hue, 1.0, 1.0)
	timer_label.modulate = color   # rainbow effect

func _ready():
	timer_label.visible = false
	self.pressed.connect(_on_button_pressed)
	video_player.finished.connect(_on_video_finished)
	video_player.visible = false
	video_player.autoplay = false
	
	# Get the actual LOOP_END_TIME from the music node
	var music = get_node("/root/StartupMusic")
	if music and "LOOP_END_TIME" in music:
		loop_end_time = music.LOOP_END_TIME

func _on_button_pressed():
	# Prevent multiple timers if the button is spammed
	if is_waiting:
		return
	
	var music = get_node("/root/StartupMusic")
	var current_pos = music.get_playback_position()
	
	# Not ready yet → start count‑up to LOOP_END_TIME
	if current_pos <= loop_end_time:
		is_waiting = true
		current_offset = current_pos - loop_end_time   # negative value
		timer_label.visible = true
		_update_label()
		
		# Create a runtime timer (0.1 second updates)
		runtime_timer = Timer.new()
		runtime_timer.wait_time = 0.1
		runtime_timer.one_shot = false
		runtime_timer.timeout.connect(_on_count_tick)
		add_child(runtime_timer)
		runtime_timer.start()
		return
	
	# Already past LOOP_END_TIME → proceed immediately
	_proceed_to_video()

func _on_count_tick():
	current_offset += runtime_timer.wait_time   # count up
	_update_label()
	
	if current_offset >= 0.0:
		# Reached the target → stop timer and proceed
		runtime_timer.stop()
		runtime_timer.queue_free()
		runtime_timer = null
		is_waiting = false
		_proceed_to_video()

func _update_label():
	# Show one decimal place (e.g., -45.4)
	timer_label.text = "aligning music with game: \n%.1f" % current_offset

func _proceed_to_video():
	# Free the music, hide button, show and play video
	var music = get_node("/root/StartupMusic")
	if music:
		music.queue_free()
	
	self.visible = false
	video_player.visible = true
	video_player.play()

func _on_video_finished():
	get_tree().change_scene_to_packed(mainScene)
