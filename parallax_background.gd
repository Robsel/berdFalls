extends ParallaxBackground

@export var scroll_speed : float = 100.0
@onready var bg_sprite = $ParallaxLayer/Sprite2D

func _ready():
	# ensure we actually get _process calls
	set_process(true)
	# set up your region here if you need dynamic sizing
	_update_region()
	get_viewport().connect("size_changed", Callable(self, "_update_region"))

func _process(delta: float) -> void:
	# debug: see the scroll_offset Sgoing up
	scroll_offset.y += scroll_speed * delta
	
	

func _update_region() -> void:
	bg_sprite.region_enabled = true
	var vp = get_viewport().get_visible_rect().size
	var tile = bg_sprite.texture.get_size()
	var rows = ceil(vp.y / tile.y) + 1
	bg_sprite.region_rect = Rect2(0, 0, vp.x, tile.y * rows)
