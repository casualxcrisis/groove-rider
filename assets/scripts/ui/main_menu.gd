extends Node2D

func _process(delta: float) -> void:
	if Input.is_action_just_released("jump"):
		set_modulate(lerp(get_modulate(), Color(0,0,0,1), 0.2))
		%Background.visible = false
		%Title.visible = false
		%StartMsg.visible = false
		%InstructionsPage.visible = true
		
