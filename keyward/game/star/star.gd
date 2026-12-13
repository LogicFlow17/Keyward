extends ColorRect

const speed = 5.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	rotation = randf_range(-3.14, 3.14)
	scale.x = randf_range(1.0, 2.0)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position.x = -speed * delta
