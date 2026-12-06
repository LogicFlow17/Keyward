extends Marker2D
class_name BulletShooter

var bullet_scene = load("res://bullet/bullet.tscn")
@export var bullet_velocity: Vector2
@export var shoot_enemy_bullets := true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func shoot_key(key):
	var bullet = bullet_scene.instantiate()
	bullet.key = key
	bullet.position = global_position
	bullet.velocity = bullet_velocity
	bullet.enemy_bullet = shoot_enemy_bullets
	get_tree().get_first_node_in_group("Projectiles").add_child(bullet)
