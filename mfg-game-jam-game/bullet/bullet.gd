extends Area2D
class_name Bullet

@export var key = InputEventKey
@export var velocity: Vector2
@export var enemy_bullet := true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	area_entered.connect(_on_area_entered)
	if String.chr(key.keycode) == "�":
		$BulletKeyText.text = OS.get_keycode_string(key.keycode)
	else:
		$BulletKeyText.text = String.chr(key.keycode)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	position += velocity * delta


func _on_area_entered(area: Area2D) -> void:
	self.queue_free()
	if enemy_bullet:
		KeyManager.remove_key(key, true)
	else:
		KeyManager.add_key(key, false)
