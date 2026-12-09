extends Area2D
class_name Bullet

@export var keys = []
@export var velocity: Vector2
@export var enemy_bullet := true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	area_entered.connect(_on_area_entered)
	if len(keys) > 0:
		if keys[-1] >= 400000 or String.chr(keys[-1]) == "�":
			$BulletKeyText.text = OS.get_keycode_string(keys[-1])
		else:
			$BulletKeyText.text = String.chr(keys[-1])


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	position += velocity * delta
	if not enemy_bullet and position.x > 640:
		for key in keys:
			KeyManager.add_key(key, false)
		queue_free()
	elif enemy_bullet and position.x < 0:
		queue_free()
		if len(keys) > 0 and get_tree().get_first_node_in_group("Player"):
			get_tree().get_first_node_in_group("Player").get_node("HealthComponent").take_damage(self)

func _on_area_entered(area: Area2D) -> void:
	if area is Bullet and enemy_bullet != area.enemy_bullet:
		for key in keys:
			KeyManager.remove_key(key, true)
	elif area.get_parent() is Player:
		for key in keys:
			KeyManager.remove_key(key, true)
	elif area.get_parent() is BasicEnemy:
		for key in keys:
			KeyManager.add_key(key, false)
	if not(area is Bullet and enemy_bullet == area.enemy_bullet):
		queue_free()
