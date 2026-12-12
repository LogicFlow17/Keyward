extends Node

enum States{
	INTRO,
	PLAYING,
	DIED
}

@export var current_state := States.INTRO
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_tree().get_first_node_in_group("StartingCutscene").animation_finished.connect(start_game)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func start_game(amin_name):
	if amin_name == "starting_cutscene":
		transition_to_state(States.PLAYING)

func transition_to_state(state:States):
	if state == States.PLAYING:
		get_tree().paused = false
		get_tree().get_first_node_in_group("StartingCutscene").play("started_cutscene")
		
