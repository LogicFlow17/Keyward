extends Area2D
class_name Explosion

@export var explosion_radius: int
@export var explosion_strength: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$CollisionShape2D.shape.radius = explosion_radius
	await get_tree().create_timer(0.03).timeout
	$CollisionShape2D.disabled = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	queue_free()
