extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$EnemiesLabel.text = "Enemies Left: "+str(get_tree().get_first_node_in_group("Enemies").get_child_count())
	$ScoreLabel.text = "Score: "+str(GameplayManager.score)
