extends Node

var basic_enemy = load("res://enemy/basic_enemy.tscn")

@export var score = 0
@export var level = 1
@export var enemy_grid = []
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for tile in 40:
		enemy_grid.append(null)
	spawn_waves()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if get_tree().get_first_node_in_group("Enemies").get_child_count() == 0:
		level_up()
func level_up():
	level += 1
	spawn_waves()

func spawn_waves():
	var col_amount = clampi(level,2, 5)
	for column in col_amount:
		var current_column = (5-col_amount+column)
		var enemy_config = BasicEnemyResource.new()
		enemy_config.enemy_type = clampi(int((current_column / 2.0) + (level/2.0) - 1.0), 1, 3)
		enemy_config.max_health = enemy_config.enemy_type
		enemy_config.bullet_speed = 300 - (enemy_config.enemy_type * 50)
		enemy_config.movement_speed = 2.1 - (level * 0.1)
		for row in 8:
			var enemy = basic_enemy.instantiate()
			enemy.get_node("EnemyGridComponent").grid_position = row + (current_column * 8)
			enemy_grid[row + (current_column * 8)] = enemy
			enemy.config = enemy_config
			get_tree().get_first_node_in_group("Enemies").add_child(enemy)
