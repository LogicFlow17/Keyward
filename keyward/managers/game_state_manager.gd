extends Node

enum States{
	TITLE,
	INTRO,
	PLAYING,
	DIED
}

@export var current_state := States.TITLE
var game = load("res://game/game.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	get_tree().paused = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func start_game(amin_name):
	if amin_name == "starting_cutscene":
		transition_to_state(States.PLAYING)

func transition_to_state(state:States):
	if state == States.INTRO:
		get_tree().root.get_node("Main/AnimationPlayer").play("transition_in")
		await get_tree().create_timer(0.5).timeout
		if get_tree().get_first_node_in_group("Game"):
			get_tree().get_first_node_in_group("Game").queue_free()
		await get_tree().create_timer(0.1).timeout
		get_tree().root.get_node("Main").add_child(game.instantiate())
		GameplayManager.reset_game()
		#get_tree().paused = false
		print(get_tree().get_nodes_in_group("StartingCutscene"))
		get_tree().get_first_node_in_group("StartingCutscene").animation_finished.connect(start_game)
		current_state = States.INTRO
	if state == States.PLAYING:
		get_tree().paused = false
		get_tree().get_first_node_in_group("StartingCutscene").play("started_cutscene")
		current_state = States.PLAYING
	elif state == States.DIED:
		get_tree().get_first_node_in_group("StartingCutscene").play("game_over")
		get_tree().paused = true
		current_state = States.DIED
