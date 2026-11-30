extends Node2D
var instructions_text1_bool = false
var instructions_text2_bool = false
var instructions_text3_bool = false
var instructions_text4_bool = false
var instructions_text5_bool = false
var instructions_text6_bool = false
var instructions_text7_bool = false
var instructions_text8_bool = false


func _process(delta: float) -> void:
	if Input.is_action_just_released("jump"):
		%Background.visible = false
		%Title.visible = false
		%StartMsg.visible = false
		%InstructionsPage.visible = true
		%InstructionsText1.visible = true
		instructions_text1_bool = true
	if instructions_text1_bool:
		%InstructionsText1.visible_characters += 1
		await get_tree().create_timer(4).timeout
		%InstructionsText1.visible = false
		instructions_text1_bool = false
		instructions_text2_bool = true
	if instructions_text2_bool:
		%InstructionsText2.visible = true
		%InstructionsText2.visible_characters += 1
		await get_tree().create_timer(4).timeout
		%InstructionsText2.visible = false
		instructions_text2_bool = false
		instructions_text3_bool = true
	if instructions_text3_bool:
		%InstructionsText3.visible = true
		%InstructionsText3.visible_characters += 1
		await get_tree().create_timer(4).timeout
		%InstructionsText3.visible = false
		instructions_text3_bool = false
		instructions_text4_bool = true
	if instructions_text4_bool:
		%InstructionsText4.visible = true
		%InstructionsText4.visible_characters += 1
		await get_tree().create_timer(4).timeout
		%InstructionsText4.visible = false
		instructions_text4_bool = false
		instructions_text5_bool = true
	if instructions_text5_bool:
		%InstructionsText5.visible = true
		
		
