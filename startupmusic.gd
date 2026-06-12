extends AudioStreamPlayer

signal max_polyphony_reached

const LOOP_END_TIME := 2 * 60 + 25.4
const PAUSE_DURATION := 6.0
const MAX_POLYPHONY := 40

var _waiting := false
var _polyphony_triggered := false

func _ready() -> void:
	autoplay = false
	playing = false
	play()

func _process(_delta: float) -> void:
	_check_polyphony()
	if _waiting:
		return
	
	if playing and get_playback_position() >= LOOP_END_TIME:
		_wait_and_loop()

func _wait_and_loop() -> void:
	_waiting = true
	stop()
	
	await get_tree().create_timer(PAUSE_DURATION).timeout

	seek(0.0)
	play()
	_waiting = false

func _check_polyphony() -> void:
	if _polyphony_triggered:
		return
	if !get_stream_playback():
		return
	var playback := get_stream_playback()
	if playback is AudioStreamPlaybackPolyphonic:
		if playback.get_playback_count() >= MAX_POLYPHONY:
			_polyphony_triggered = true
			emit_signal("max_polyphony_reached")
