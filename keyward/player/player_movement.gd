extends PathFollow2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if get_tree().get_first_node_in_group("Player"):
		get_tree().get_first_node_in_group("Player").position = lerp(get_tree().get_first_node_in_group("Player").position, position, 0.4)

func _input(event):
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == 4:
			progress_ratio -= 0.142857
		elif event.button_index == 5:
			progress_ratio += 0.142857
