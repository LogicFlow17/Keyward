extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$EnemiesLabel.text = "Wave "+str(GameplayManager.wave)
	$ScoreLabel.text = "Score: "+str(GameplayManager.score)
	$ComboLabel.visible = GameplayManager.combo > 1
	$ComboLabel.text = "x"+str(GameplayManager.combo)+" Combo"
	$ComboProgressBar.visible = GameplayManager.combo > 1
	$ComboProgressBar.value = GameplayManager.combo_timer
	$AddedScoreLabel.text = "+"+str(GameplayManager.score_added)
