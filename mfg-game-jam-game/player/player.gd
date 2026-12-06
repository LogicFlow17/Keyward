extends CharacterBody2D
class_name Player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _input(event: InputEvent):
	if event is InputEventKey and event.pressed and not KeyManager.check_if_key_pressed(event.keycode):
		KeyManager.add_key(event.keycode, true)
		$BulletShooter.shoot_key(event.keycode)
