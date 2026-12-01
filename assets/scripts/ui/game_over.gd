extends Node2D


func _process(delta: float) -> void:
	%GameOver.visible_characters += 1
	await get_tree().create_timer(2).timeout
	%HighScore.text = str("High Score:\n") + var_to_str(Global.high_score)
	%HighScore.visible_characters += 1
	
func _ready() -> void:
	%Death.play()
	await get_tree().create_timer(10).timeout
	get_tree().change_scene_to_file("res://levels/main_menu.tscn")
