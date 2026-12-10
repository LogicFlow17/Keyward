extends Area2D
class_name Bullet

@export var keys = []
@export var velocity: Vector2
@export var enemy_bullet := true
@export var colour_pallettes: Array[PackedColorArray]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	area_entered.connect(_on_area_entered)
	$AnimatedSprite2D.get_material().set_shader_parameter("colour_palette", colour_pallettes[0])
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
	$AnimatedSprite2D.get_material().set_shader_parameter("colour_palette", colour_pallettes[clampi((len(keys) - 1), 0, (len(colour_pallettes) - 1))])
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
				KeyManager.remove_key(area.keys.pop_at(-1), false)
				KeyManager.remove_key(keys.pop_at(-1), true)
			queue_free()
		elif len(keys) == len(area.keys):
			for key in keys:
				KeyManager.remove_key(key, true)
			queue_free()
	elif area.get_parent() is Player:
		for key in keys:
			KeyManager.remove_key(key, true)
	elif area.get_parent() is BasicEnemy:
		for key in keys:
			KeyManager.add_key(key, false)
	if not area is Bullet:
		queue_free()
