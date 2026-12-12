extends CharacterBody2D
class_name Player

var explosion_scene = load("res://explosion/explosion.tscn")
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


func _on_health_component_hit() -> void:
	HitStopManager.hit_stop(0.3)
	ScreenShakeManager.screen_shake(20, 0.5)


func _on_health_component_died() -> void:
	var explosion = explosion_scene.instantiate()
	explosion.explosion_radius = 0
	explosion.global_position = global_position
	get_tree().get_first_node_in_group("Projectiles").call_deferred("add_child",explosion)
	ScreenShakeManager.screen_shake(100.0, 1.0)
	HitStopManager.hit_stop(1)
	await get_tree().create_timer(1.0, true, false, true).timeout
	queue_free()
	get_tree().paused = true
