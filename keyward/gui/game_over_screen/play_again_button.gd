extends Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(GameStateManager.transition_to_state.bind(GameStateManager.States.INTRO))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
