extends CharacterBody2D
class_name Player

var held_keys = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _input(event: InputEvent):
	if event is InputEventKey and event.pressed and not KeyManager.check_if_key_pressed(event.keycode):
		KeyManager.add_key(event.keycode, true)
		print(event.keycode)
		if Input.is_action_pressed("hold_bullets"):
			held_keys.append(event.keycode)
		else:
			$BulletShooter.shoot_key([event.keycode])
	elif Input.is_action_just_released("hold_bullets") and len(held_keys) > 0:
		$BulletShooter.shoot_key(held_keys.duplicate())
		held_keys.clear()
