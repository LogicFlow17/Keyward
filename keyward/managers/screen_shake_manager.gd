extends Node

var screen_shake_intensity = 0.0
var screen_shake_time = 0.0
var current_screen_shake_time = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if get_tree().get_first_node_in_group("Camera"):
		get_tree().get_first_node_in_group("Camera").offset = Vector2(randi_range(screen_shake_intensity * -1.0, screen_shake_intensity), randi_range(screen_shake_intensity * -1.0, screen_shake_intensity))
		screen_shake_intensity = lerpf(screen_shake_intensity, 0.0, 1.0 - (current_screen_shake_time / screen_shake_time))
		current_screen_shake_time = max(current_screen_shake_time - delta, 0.0)
		await get_tree().create_timer(0.2).timeout

func screen_shake(strength, time):
	screen_shake_intensity = strength
	screen_shake_time = time
	current_screen_shake_time = time
