extends Node2D
var instructions_text1_bool = false
var instructions_text2_bool = false
var instructions_text3_bool = false
var instructions_text4_bool = false
var instructions_text5_bool = false
var instructions_text6_bool = false
var instructions_text7_bool = false
var instructions_text8_bool = false
var countdown_bool = false
signal timer_start

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	%StartCountdown.one_shot = true
	%StartCountdown.set_wait_time(4)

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
	elif instructions_text2_bool:
		%InstructionsText2.visible = true
		%InstructionsText2.visible_characters += 1
		await get_tree().create_timer(4).timeout
		%InstructionsText2.visible = false
		instructions_text2_bool = false
		instructions_text3_bool = true
	elif instructions_text3_bool:
		%InstructionsText3.visible = true
		%InstructionsText3.visible_characters += 1
		await get_tree().create_timer(4).timeout
		%InstructionsText3.visible = false
		instructions_text3_bool = false
		instructions_text4_bool = true
	elif instructions_text4_bool:
		%InstructionsText4.visible = true
		%InstructionsText4.visible_characters += 1
		await get_tree().create_timer(4).timeout
		%InstructionsText4.visible = false
		instructions_text4_bool = false
		instructions_text5_bool = true
	elif instructions_text5_bool:
		%InstructionsText5.visible = true
		%InstructionsText5.visible_characters += 1
		await get_tree().create_timer(4).timeout
		%InstructionsText5.visible = false
		instructions_text5_bool = false
		instructions_text6_bool = true
	elif instructions_text6_bool:
		%InstructionsText6.visible = true
		%InstructionsText6.visible_characters += 1
		await get_tree().create_timer(4).timeout
		%InstructionsText6.visible = false
		instructions_text6_bool = false
		instructions_text7_bool = true
	elif instructions_text7_bool:
		%InstructionsText7.visible = true
		%InstructionsText7.visible_characters += 1
		await get_tree().create_timer(4).timeout
		%InstructionsText7.visible = false
		instructions_text7_bool = false
		instructions_text8_bool = true
	elif instructions_text8_bool:
		%InstructionsText8.visible = true
		%InstructionsText8.visible_characters += 1
		await get_tree().create_timer(4).timeout
		%InstructionsText8.visible = false
		instructions_text8_bool = false
		countdown_bool = true
	elif countdown_bool:
		timer_start.emit()
		countdown_bool = false	
	%CountdownNums.text = var_to_str(int(%StartCountdown.time_left))
	print(%StartCountdown.wait_time)
	print(%StartCountdown.time_left)


func _on_start_countdown_timeout() -> void:
	get_tree().change_scene_to_file("res://levels/main_game.tscn")


func _on_timer_start() -> void:
	%StartCountdown.start()
	%CountdownNums.visible = true
