extends Node

var player_keys = []
var enemy_keys = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func add_key(key, player):
	if not check_if_key_pressed(key, player) and key.pressed:
		var key_list = get_list(player)
		key_list.append(key.keycode)
		print(key_list)

func check_if_key_pressed(key, player) -> bool:
	var key_list = get_list(player)
	for current_key in key_list:
		if current_key == key.keycode:
			return true
	return false

func get_list(player):
	if player:
		return player_keys
	else:
		return enemy_keys

func remove_key(key, player):
	var key_list = get_list(player)
	key_list.erase(key.keycode)
