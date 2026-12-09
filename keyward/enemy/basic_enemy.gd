extends CharacterBody2D
class_name BasicEnemy

@export var config: BasicEnemyResource

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$HealthComponent.max_health = config.max_health
	$HealthComponent.health = $HealthComponent.max_health
	$BulletShooter.bullet_velocity.x = config.bullet_speed * -1.0
	$MovementTimer.wait_time = config.movement_speed
	$MovementTimer.timeout.connect(make_move)
	$Sprite2D.play(str(config.enemy_type))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Sprite2D.position = lerp($Sprite2D.position, Vector2(0.0, 0.0), 0.4)

func make_move():
	$EnemyGridComponent.check_surrounding_area()
	if get_tree().get_first_node_in_group("Player") and get_tree().get_first_node_in_group("Player").global_position.y - global_position.y < -2 and $EnemyGridComponent.left_open and config.enemy_type > 1:
		$Sprite2D.position.y += 32
		$EnemyGridComponent.move_enemy(-1)
	elif get_tree().get_first_node_in_group("Player") and get_tree().get_first_node_in_group("Player").global_position.y - global_position.y > 2 and $EnemyGridComponent.right_open and config.enemy_type > 1:
		$Sprite2D.position.y -= 32
		$EnemyGridComponent.move_enemy(1)
	elif get_tree().get_first_node_in_group("Player") and abs(get_tree().get_first_node_in_group("Player").global_position.y - global_position.y) < 17+(32 * (config.enemy_type-1)) and $EnemyGridComponent.unobstructed:
		if len(KeyManager.enemy_keys) > 0 and randi_range(1, config.enemy_type) == 1:
			$BulletShooter.shoot_key([KeyManager.enemy_keys[0]])
			KeyManager.remove_key(KeyManager.enemy_keys[0], false)
		else:
			$BulletShooter.shoot_key([])
