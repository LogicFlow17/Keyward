extends Node

var keys_pressed = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func add_key(key):
	if not check_if_key_pressed(key) and key.pressed:
		keys_pressed.append(key)
		print(OS.get_keycode_string(key.keycode))

func check_if_key_pressed(key) -> bool:
	for current_key in keys_pressed:
		if current_key.keycode == key.keycode:
			return true
	return false
