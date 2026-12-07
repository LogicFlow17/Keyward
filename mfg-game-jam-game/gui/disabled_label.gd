extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	text = "Can't Use: "
	for key in KeyManager.player_keys:
		if key >= 400000 or String.chr(key) == "�":
			text += OS.get_keycode_string(key)
		else:
			text += String.chr(key)
		text += " "
