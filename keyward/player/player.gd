extends CharacterBody2D
class_name Player

var held_keys = []
@export var explosive_bullets_amount = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$BulletShooter.shoot_explosive_bullets = explosive_bullets_amount > 0

func _input(event: InputEvent):
	if event is InputEventKey and event.pressed and not KeyManager.check_if_key_pressed(event.keycode):
		KeyManager.add_key(event.keycode, true)
		if Input.is_action_pressed("hold_bullets"):
			held_keys.append(event.keycode)
		else:
			$BulletShooter.shoot_key([event.keycode])
			explosive_bullets_amount = max(explosive_bullets_amount - 1, 0)
	elif Input.is_action_just_released("hold_bullets") and len(held_keys) > 0:
		$BulletShooter.shoot_key(held_keys.duplicate())
		explosive_bullets_amount = max(explosive_bullets_amount - 1, 0)
		held_keys.clear()
