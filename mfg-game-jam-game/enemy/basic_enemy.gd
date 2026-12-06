extends CharacterBody2D
class_name BasicEnemy

@export var stats: BasicEnemyResource

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$HealthComponent.max_health = stats.max_health
	$BulletShooter.bullet_velocity.x = stats.bullet_speed * -1.0
	$MovementTimer.timeout.connect(make_move)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func make_move():
	if abs(get_tree().get_first_node_in_group("Player").global_position.y - global_position.y) < 50:
		if len(KeyManager.enemy_keys) > 0:
			$BulletShooter.shoot_key(KeyManager.enemy_keys[0])
			KeyManager.remove_key(KeyManager.enemy_keys[0], false)
		else:
			$BulletShooter.shoot_key(null)
			KeyManager.remove_key(null, false)
