extends Control

var star_scene = load("res://game/star/star.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for star in 200:
		var current_star = star_scene.instantiate()
		current_star.global_position = Vector2(randi_range(-640, 1280), randi_range(0, 320))
		add_child(current_star)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	for star in 200 - get_child_count():
		var current_star = star_scene.instantiate()
		current_star.position = Vector2(1400, randi_range(0, 320))
		add_child(current_star)
