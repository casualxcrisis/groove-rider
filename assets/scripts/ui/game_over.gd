extends Node2D


func _process(delta: float) -> void:
	%GameOver.visible_characters += 1
	%HighScore.text = str("High Score:\n") + var_to_str(Global.high_score)
