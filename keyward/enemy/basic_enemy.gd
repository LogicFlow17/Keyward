extends CharacterBody2D
class_name BasicEnemy

var explosion_scene = load("res://explosion/explosion.tscn")
@export var config: BasicEnemyResource

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$HealthComponent.max_health = config.max_health
	$HealthComponent.health = $HealthComponent.max_health
	$BulletShooter.bullet_velocity.x = config.bullet_speed * -1.0
	$BulletShooter.shoot_explosive_bullets = config.explosive
	$MovementTimer.start(float(randi_range(65 - (config.enemy_type * 5), 35 - (config.enemy_type * 5))) / 10.0)
	$MovementTimer.timeout.connect(make_move)
	$Sprite2D.play(str(config.enemy_type))
	$Sprite2D/HealthLabel.text = str($HealthComponent.health)
	if config.explosive:
		$Sprite2D.self_modulate = Color(1.0, 0.357, 0.325, 1.0)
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
	if get_tree().get_first_node_in_group("Player") and $EnemyGridComponent.unobstructed and GameplayManager.wave_timer > 0.3:
		var keys_to_shoot = []
		for key in config.enemy_type:
			if len(KeyManager.enemy_keys) > 0:
				keys_to_shoot.insert(0, KeyManager.enemy_keys[0])
				KeyManager.remove_key(KeyManager.enemy_keys[0], false)
			else:
				keys_to_shoot.insert(0, null)
		$BulletShooter.shoot_key(keys_to_shoot)
	$MovementTimer.start(float(randi_range(35 - config.enemy_type, 3)) / 10.0)

func enemy_hit():
	$Sprite2D/HealthLabel.text = str($HealthComponent.health)

func enemy_died():
	$EnemyGridComponent.remove_enemy()
	if config.explosive:
		var explosion = explosion_scene.instantiate()
		explosion.explosion_strength = config.enemy_type * 2
		explosion.explosion_radius = 32
		explosion.global_position = global_position
		get_tree().get_first_node_in_group("Projectiles").call_deferred("add_child", explosion)
		HitStopManager.hit_stop(0.3)
	else:
		var explosion = explosion_scene.instantiate()
		explosion.explosion_strength = 0
		explosion.explosion_radius = 0
		explosion.global_position = global_position
		get_tree().get_first_node_in_group("Projectiles").call_deferred("add_child", explosion)
	GameplayManager.add_score(150 + ((config.enemy_type - 1) * 200))
	ScreenShakeManager.screen_shake(3.0, 0.2)
	queue_free()
