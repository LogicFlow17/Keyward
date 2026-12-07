extends Node

var basic_enemy = load("res://enemy/basic_enemy.tscn")

@export var score = 0
@export var level = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	spawn_waves()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if get_tree().get_first_node_in_group("Enemies").get_child_count() == 0:
		level_up()

func level_up():
	level += 1
	spawn_waves()

func spawn_waves():
	for column in 3:
		for row in 8:
			var enemy = basic_enemy.instantiate()
			var enemy_config = BasicEnemyResource.new()
			enemy.global_position.x = 600 - (column * 36)
			enemy.global_position.y = 36 + (row * 32)
			enemy_config.max_health = 1
			enemy_config.bullet_speed = 300
			enemy_config.movement_speed = 2.0
			enemy.config = enemy_config
			get_tree().get_first_node_in_group("Enemies").add_child(enemy)
