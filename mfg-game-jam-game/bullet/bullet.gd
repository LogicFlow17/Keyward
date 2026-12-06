extends Area2D
class_name Bullet

@export var key = 0
@export var strength = 0
@export var velocity: Vector2
@export var enemy_bullet := true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	area_entered.connect(_on_area_entered)
	if key is int:
		if key >= 400000 or String.chr(key) == "�":
			$BulletKeyText.text = OS.get_keycode_string(key)
		else:
			$BulletKeyText.text = String.chr(key)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	position += velocity * delta

func _on_area_entered(area: Area2D) -> void:
	if area is Bullet and enemy_bullet == area.enemy_bullet:
		if area.strength >= strength:
			print(OS.get_keycode_string(key))
			area.strength += 1
			KeyManager.add_key(key, false)
			print(strength, area.strength)
			self.queue_free()
	else:
		if enemy_bullet:
			KeyManager.remove_key(key, true)
		else:
			KeyManager.add_key(key, false)
		self.queue_free()
