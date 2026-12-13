extends Node

var basic_enemy = load("res://enemy/basic_enemy.tscn")

@export var score = 0
@export var score_added = 0
@export var highest_score_added = 0
@export var wave = 0
@export var combo = 0
@export var highest_combo = 0
@export var combo_timer = 1.0
@export var wave_timer = 15.0
@export var explosive_bullet_progress = 0
@export var enemy_grid = []
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	combo_timer = max(combo_timer - delta, 0.0)
	wave_timer = max(wave_timer - delta, 0.0)
	if combo_timer == 0.0:
		combo = 0
		score_added = 0
	if wave_timer == 0.0:
		new_wave()
		wave_timer = 15.0

func reset_game():
	score = 0
	score_added = 0
	highest_score_added = 0
	wave = 0
	combo = 0
	highest_combo = 0
	combo_timer = 1.0
	wave_timer = 15.0
	explosive_bullet_progress = 0
	enemy_grid.clear()
	for tile in 80:
		enemy_grid.append(null)
	for i in 3:
		new_wave()

func new_wave():
	wave += 1
	#print(enemy_grid)
	for ship in 80:
		var current_ship = enemy_grid[ship]
		if current_ship != null:
			current_ship.get_node("EnemyGridComponent").check_surrounding_area()
			if current_ship.get_node("EnemyGridComponent").front_open:
				current_ship.get_node("EnemyGridComponent").move_enemy(-8)
				current_ship.get_node("Sprite2D").position.x += 36
	spawn_wave()
	for ship in 8:
		var current_ship = enemy_grid[ship]
		if current_ship != null and get_tree().get_first_node_in_group("Player"):
			get_tree().get_first_node_in_group("Player").get_node("HealthComponent").take_damage(5)
			return

func add_score(amount):
	var score_to_add = int(amount * (combo_timer + 1))
	score += score_to_add
	score_added += score_to_add
	highest_score_added = max(score_added, highest_score_added)
	explosive_bullet_progress += score_to_add
	if explosive_bullet_progress > 15000:
		get_tree().get_first_node_in_group("Player").explosive_bullets_amount += 3
		explosive_bullet_progress -= 15000
	combo += 1
	highest_combo = max(combo, highest_combo)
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
