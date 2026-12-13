extends Node
class_name HealthComponent
signal died
signal hit

@export var max_health: int
@export var health: int
@export var hitbox: Area2D
@export var animation_player: AnimationPlayer
@export var hit_sound_effect: AudioStreamPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	health = max_health
	hitbox.area_entered.connect(take_damage)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func take_damage(area):
	if health > 0:
		if area is Bullet:
			health -= len(area.keys)
		elif area is Explosion:
			health -= area.explosion_strength
		elif area is int:
			health -= area
		if health <= 0:
			emit_signal("died")
		else:
			animation_player.play("hit")
			hit_sound_effect.play()
			emit_signal("hit")
