extends CharacterBody2D
class_name BasicEnemy

@export var config: BasicEnemyResource

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$HealthComponent.max_health = config.max_health
	$HealthComponent.health = $HealthComponent.max_health
	$BulletShooter.bullet_velocity.x = config.bullet_speed * -1.0
	$MovementTimer.start(float(randi_range(60, 10)) / 10.0)
	$MovementTimer.timeout.connect(make_move)
	$Sprite2D.play(str(config.enemy_type))
	$Sprite2D/HealthLabel.text = str($HealthComponent.health)
	$HealthComponent.hit.connect(enemy_hit)
	$HealthComponent.died.connect(enemy_died)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Sprite2D.position = lerp($Sprite2D.position, Vector2(0.0, 0.0), 0.4)

func make_move():
	$EnemyGridComponent.check_surrounding_area()
	#if get_tree().get_first_node_in_group("Player") and get_tree().get_first_node_in_group("Player").global_position.y - global_position.y < -2 and $EnemyGridComponent.left_open and config.enemy_type > 1:
		#$Sprite2D.position.y += 32
		#$EnemyGridComponent.move_enemy(-1)
	#elif get_tree().get_first_node_in_group("Player") and get_tree().get_first_node_in_group("Player").global_position.y - global_position.y > 2 and $EnemyGridComponent.right_open and config.enemy_type > 1:
		#$Sprite2D.position.y -= 32
		#$EnemyGridComponent.move_enemy(1)
	if get_tree().get_first_node_in_group("Player") and $EnemyGridComponent.unobstructed:
		var keys_to_shoot = []
		for key in config.enemy_type:
			if len(KeyManager.enemy_keys) > 0:
				keys_to_shoot.insert(0, KeyManager.enemy_keys[0])
				KeyManager.remove_key(KeyManager.enemy_keys[0], false)
			else:
				keys_to_shoot.insert(0, null)
		$BulletShooter.shoot_key(keys_to_shoot)
		$MovementTimer.start(float(randi_range(30, 3)) / 10.0)

func enemy_hit():
	$Sprite2D/HealthLabel.text = str($HealthComponent.health)

func enemy_died():
	$EnemyGridComponent.remove_enemy()
	GameplayManager.add_score(150 + ((config.enemy_type - 1) * 200))
	queue_free()
