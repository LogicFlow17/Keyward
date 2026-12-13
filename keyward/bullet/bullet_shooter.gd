extends Marker2D
class_name BulletShooter

var bullet_scene = load("res://bullet/bullet.tscn")
@export var bullet_velocity: Vector2
@export var shoot_enemy_bullets := true
@export var shoot_explosive_bullets := false
@export var animation_player: AnimationPlayer
@export var shoot_noise: AudioStreamPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func shoot_key(keys):
	var bullet = bullet_scene.instantiate()
	bullet.keys = keys
	bullet.position = global_position
	bullet.velocity = bullet_velocity
	bullet.enemy_bullet = shoot_enemy_bullets
	bullet.explosive_bullet = shoot_explosive_bullets
	shoot_noise.pitch_scale = randf_range(1.0, 2.0)
	shoot_noise.play()
	if shoot_explosive_bullets:
		for i in (5 - len(keys)):
			bullet.keys.append(null)
	get_tree().get_first_node_in_group("Projectiles").add_child(bullet)
	if not animation_player.is_playing():
		animation_player.play("shoot")
