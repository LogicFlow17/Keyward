extends ColorRect

const speed = 20.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	rotation = randf_range(-3.14, 3.14)
	var star_scale = randf_range(2.0, 4.0)
	scale = Vector2(star_scale, star_scale)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position.x -= speed * delta
	if global_position.x < -1280:
		queue_free()
