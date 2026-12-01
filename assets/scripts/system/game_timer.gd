extends Timer

func _ready() -> void:
	%GameTimer.wait_time = Global.base_time
	%GameTimer.one_shot = true
	%GameTimer.autostart = true #alter later for delay for tutorial level -- or maybe just have a level transition and only set this in main


func _process(_delta: float) -> void:
	#print(%GameTimer.time_left)
	if %GameTimer.time_left == 0.0:
		get_tree().change_scene_to_file("res://levels/game_over.tscn")

func _jump_miss():
	%JumpMissSound.play()
	%JumpMiss.visible = true
	await get_tree().create_timer(0.5).timeout
	%JumpMiss.visible = false

func _on_hurt_pickup_zone_body_entered(body: Node3D) -> void:
	if body.is_in_group("big_water"):
		%WaterSound.play()
		%GameTimer.start(%GameTimer.time_left + Global.big_water)
		body.queue_free()
	elif body.is_in_group("small_water"):
		%WaterSound.play()
		%GameTimer.start(%GameTimer.time_left + Global.small_water)
		body.queue_free()
	elif body.is_in_group("small_fire"):
		%FireExtinguish.play()
		Global.fire_score += Global.small_fire_pts
		%GameTimer.start(%GameTimer.time_left - Global.small_fire_cost)
		body.queue_free()
	elif body.is_in_group("big_fire"):
		%FireExtinguish.play()
		Global.fire_score += Global.big_fire_pts
		%GameTimer.start(%GameTimer.time_left - Global.big_fire_cost)
		body.queue_free()
	elif body.is_in_group("death_obstacle"):
		Global.high_score = Global.fire_score
		get_tree().call_deferred("change_scene_to_file", "res://levels/game_over.tscn")
	elif body.is_in_group("jump_object"):
		_jump_miss()
		%GameTimer.start(%GameTimer.time_left - Global.jump_miss_cost)
