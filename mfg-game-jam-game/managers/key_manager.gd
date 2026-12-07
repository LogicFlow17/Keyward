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
	if key is int:
		if player:
			if not check_if_key_pressed(key):
				player_keys.append(key)
		else:
			enemy_keys.append(key)

func check_if_key_pressed(key) -> bool:
	for current_key in player_keys:
		if current_key == key:
			return true
	return false

func get_list(player):
	if player:
		return player_keys
	else:
		return enemy_keys

func remove_key(key, player):
	var key_list = get_list(player)
	if key is int:
		key_list.erase(key)
