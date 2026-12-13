extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$WaveLabel.text = "Wave "+str(GameplayManager.wave - 2)
	$WaveProgressBar.value = GameplayManager.wave_timer
	$ScoreLabel.text = "Score: "+str(GameplayManager.score)
	$ComboLabel.visible = GameplayManager.combo > 1
	$ComboLabel.text = "x"+str(GameplayManager.combo)+" Combo"
	$ComboProgressBar.visible = GameplayManager.combo > 1
	$ComboProgressBar.value = GameplayManager.combo_timer
	$AddedScoreLabel.text = "+"+str(GameplayManager.score_added)
	if get_tree().get_first_node_in_group("Player"):
		$HealthBar.value = get_tree().get_first_node_in_group("Player").get_node("HealthComponent").health
		$ExplosiveBulletsText.text = "Explosive Bullets: "+str(get_tree().get_first_node_in_group("Player").explosive_bullets_amount)
	$ExplosiveBulletProgressBar.value = GameplayManager.explosive_bullet_progress
