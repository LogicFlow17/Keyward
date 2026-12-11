extends Area2D
class_name Bullet

var explosion_scene = load("res://explosion/explosion.tscn")

@export var keys = []
@export var velocity: Vector2
@export var enemy_bullet := true
@export var explosive_bullet := false
@export var colour_pallettes: Array[PackedColorArray]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	area_entered.connect(_on_area_entered)
	$AnimatedSprite2D.get_material().set_shader_parameter("colour_palette", len(keys))
	$AnimatedSprite2D.flip_h = enemy_bullet
	$BulletKeyText.position.x -= 2 * (int(enemy_bullet) * 2 - 1)
	if len(keys) > 0 and keys[-1] != null:
		if keys[-1] >= 400000 or String.chr(keys[-1]) == "�":
			$BulletKeyText.text = OS.get_keycode_string(keys[-1])
		else:
			$BulletKeyText.text = String.chr(keys[-1])


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	position += velocity * delta
	if not explosive_bullet:
		$AnimatedSprite2D.get_material().set_shader_parameter("colour_palette", colour_pallettes[clampi((len(keys) - 1), 0, (len(colour_pallettes) - 2))])
	else:
		$AnimatedSprite2D.get_material().set_shader_parameter("colour_palette", colour_pallettes[-1])
	if not enemy_bullet and position.x > 640:
		for key in keys:
			KeyManager.add_key(key, false)
		queue_free()
	elif enemy_bullet and position.x < 0:
		for key in keys:
			KeyManager.remove_key(key, true)
		queue_free()

func _on_area_entered(area: Area2D) -> void:
	if area is Bullet and enemy_bullet != area.enemy_bullet:
		if len(keys) < len(area.keys):
			for key in len(keys):
				KeyManager.remove_key(area.keys.pop_at(-1), true)
				KeyManager.remove_key(keys.pop_at(-1), true)
			if explosive_bullet:
				spawn_explosion()
			if enemy_bullet:
				GameplayManager.add_score(50)
			queue_free()
		elif len(keys) == len(area.keys):
			for key in keys:
				KeyManager.remove_key(key, true)
			if explosive_bullet:
				spawn_explosion()
			if enemy_bullet:
				GameplayManager.add_score(50)
			queue_free()
	elif area.get_parent() is Player:
		for key in keys:
			KeyManager.remove_key(key, true)
	elif area.get_parent() is BasicEnemy:
		for key in keys:
			KeyManager.add_key(key, false)
	elif area is Explosion:
		for key in keys:
			KeyManager.remove_key(key, true)
	if not area is Bullet:
		if explosive_bullet:
			spawn_explosion()
		queue_free()

func spawn_explosion():
	var explosion = explosion_scene.instantiate()
	explosion.explosion_strength = 5
	explosion.explosion_radius = 32
	explosion.global_position = global_position
	get_tree().get_first_node_in_group("Projectiles").call_deferred("add_child",explosion)
