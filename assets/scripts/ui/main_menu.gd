extends Node2D

func _process(delta: float) -> void:
	if Input.is_action_just_released("jump"):
		%Background.visible = false
		%Title.visible = false
		%StartMsg.visible = false
		%InstructionsPage.visible = true
		%InstructionsText.visible = true
		
