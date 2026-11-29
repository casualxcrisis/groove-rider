extends Timer

func _ready() -> void:
	%GameTimer.wait_time = Global.base_time
	%GameTimer.one_shot = true
	%GameTimer.autostart = true #alter later for delay for tutorial level -- or maybe just have a level transition and only set this in main


func _process(_delta: float) -> void:
	#print(%GameTimer.time_left)
	if %GameTimer.time_left == 0.0:
		get_tree().change_scene_to_file("res://levels/temp_game_over.tscn")
	if Global.score_mult_bool:
		_score_mult_buffer()

func _score_mult_buffer():
	await get_tree().create_timer(10).timeout #needs to be fixed - something with this timer is not behaving
	Global.score_mult_bool = false


func _on_hurt_pickup_zone_body_entered(body: Node3D) -> void:
	if body.is_in_group("big_water"):
		%WaterSound.play()
		if Global.water_mult_bool:
			%GameTimer.start(%GameTimer.time_left + (Global.big_water * 2))
		else:
			%GameTimer.start(%GameTimer.time_left + Global.big_water)
		body.queue_free()
	elif body.is_in_group("small_water"):
		%WaterSound.play()
		if Global.water_mult_bool:
			%GameTimer.start(%GameTimer.time_left + (Global.small_water * 2))
		else:
			%GameTimer.start(%GameTimer.time_left + Global.small_water)
		body.queue_free()
	elif body.is_in_group("small_fire"):
		%FireExtinguish.play()
		if Global.score_mult_bool:
			Global.fire_score += (Global.small_fire_pts * 2)
		else:
			Global.fire_score += Global.small_fire_pts
		%GameTimer.start(%GameTimer.time_left - Global.small_fire_cost)
		body.queue_free()
	elif body.is_in_group("big_fire"):
		%FireExtinguish.play()
		if Global.score_mult_bool:
			Global.fire_score += (Global.big_fire_pts * 2)
		else:
			Global.fire_score += Global.big_fire_pts
		%GameTimer.start(%GameTimer.time_left - Global.big_fire_cost)
		body.queue_free()
	elif body.is_in_group("death_obstacle"):
		get_tree().change_scene_to_file("res://levels/temp_game_over.tscn")
	elif body.is_in_group("score_mult"):
		if Global.score_mult_bool:
			pass
		else:
			Global.score_mult_bool = true
		body.queue_free()
