extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_play_button_pressed() -> void:
	GameStateManager.transition_to_state(GameStateManager.States.INTRO)
	await get_tree().create_timer(0.5).timeout
	$Bullet.queue_free()
	$Bullet2.queue_free()
	visible = false
