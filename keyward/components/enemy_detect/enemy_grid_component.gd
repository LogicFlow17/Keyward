extends Node2D
class_name EnemyGridComponent

@export var front_open: bool
@export var back_open: bool
@export var left_open: bool
@export var right_open: bool
@export var unobstructed: bool
@export var grid_position: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_position()

func _physics_process(delta: float) -> void:
	pass

func update_position():
	get_parent().global_position.x = 280 + (int(grid_position / 8) * 36)
	get_parent().global_position.y = 36 + ((grid_position % 8) * 32)

func move_enemy(offset):
	var new_position = grid_position + offset
	if new_position >= 0 and new_position < 80 and GameplayManager.enemy_grid[new_position] == null:
		GameplayManager.enemy_grid[new_position] = get_parent()
		GameplayManager.enemy_grid[grid_position] = null
		grid_position = new_position
		update_position()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func check_surrounding_area():
	front_open = (grid_position - 8) >= 0 and GameplayManager.enemy_grid[grid_position - 8] == null
	back_open = (grid_position + 8) < 80 and GameplayManager.enemy_grid[grid_position + 8] == null
	left_open = (grid_position % 8) != 0 and GameplayManager.enemy_grid[grid_position - 1] == null
	right_open = (grid_position % 8) != 7 and GameplayManager.enemy_grid[grid_position + 1] == null
	var current_cell = grid_position
	unobstructed = true
	while current_cell >= 8:
		current_cell -= 8
		if GameplayManager.enemy_grid[current_cell] != null:
			unobstructed = false
			break

func remove_enemy():
	GameplayManager.enemy_grid[grid_position] = null
