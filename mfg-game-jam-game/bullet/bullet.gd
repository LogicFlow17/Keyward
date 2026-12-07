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

func _on_area_entered(area: Area2D) -> void:
	if not area is Bullet or enemy_bullet != area.enemy_bullet:
		if enemy_bullet:
			for key in keys:
				KeyManager.remove_key(key, true)
		else:
			for key in keys:
				KeyManager.add_key(key, false)
		self.queue_free()
