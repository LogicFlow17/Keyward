extends Node

var basic_enemy = load("res://enemy/basic_enemy.tscn")

@export var score = 0
@export var score_added = 0
@export var wave = 0
@export var combo = 0
@export var combo_timer = 1.0
@export var wave_timer = 10.0
@export var enemy_grid = []
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for tile in 80:
		enemy_grid.append(null)
	for i in 3:
		new_wave()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	combo_timer = max(combo_timer - delta, 0.0)
	wave_timer = max(wave_timer - delta, 0.0)
	if combo_timer == 0.0:
		combo = 0
	if wave_timer == 0.0:
		new_wave()
		wave_timer = 20.0

func new_wave():
	wave += 1
	print(enemy_grid)
	for ship in 80:
		var current_ship = enemy_grid[ship]
		if current_ship != null:
			current_ship.get_node("EnemyGridComponent").check_surrounding_area()
			if current_ship.get_node("EnemyGridComponent").front_open:
				current_ship.get_node("EnemyGridComponent").move_enemy(-8)
				current_ship.get_node("Sprite2D").position.x += 36
	spawn_wave()

func add_score(amount):
	score += int(amount * (combo_timer + 1))
	score_added = int(amount * (combo_timer + 1))
	combo += 1
	combo_timer = 1.5

func spawn_wave():
	var enemy_config = BasicEnemyResource.new()
	enemy_config.enemy_type = clampi(int(1 + (wave/4)),1, 5)
	enemy_config.max_health = wave + (enemy_config.enemy_type * 2)
	enemy_config.bullet_speed = 300 + (wave * 10)
	for row in 8:
		var enemy = basic_enemy.instantiate()
		var current_enemy_config = enemy_config.duplicate(true)
		enemy.get_node("EnemyGridComponent").grid_position = 72 + row
		enemy.get_node("Sprite2D").position.x += 36
		enemy_grid[72 + row] = enemy
		current_enemy_config.explosive = randi_range(1, 8) == 1
		enemy.config = current_enemy_config
		get_tree().get_first_node_in_group("Enemies").add_child(enemy)
