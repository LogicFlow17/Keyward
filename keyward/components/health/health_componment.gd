extends Node
class_name HealthComponent
signal died
signal hit

@export var max_health: int
@export var health: int
@export var hitbox: Area2D
@export var animation_player: AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	health = max_health
	hitbox.area_entered.connect(take_damage)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func take_damage(area: Area2D):
	health -= 1
	if health <= 0:
		emit_signal("died")
		get_parent().queue_free()
		if get_parent() is BasicEnemy:
			get_parent().get_node("EnemyGridComponent").remove_enemy()
	else:
		animation_player.play("hit")
		emit_signal("hit")
