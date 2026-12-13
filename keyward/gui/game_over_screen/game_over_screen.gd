extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$GameOverPanel/ScoreLabel.text = "Score: "+str(GameplayManager.score)
	$GameOverPanel/WaveLabel.text = "Wave: "+str(GameplayManager.wave - 2)
	$GameOverPanel/HighestComboLabel.text = "Highest Combo: x"+str(GameplayManager.highest_combo)
	$GameOverPanel/HighestScoreAddedLabel.text = "Highest Combo Score: +"+str(GameplayManager.highest_score_added)
