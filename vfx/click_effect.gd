extends CPUParticles2D

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("click"):
		print("click")
		var mous_pos: Vector2 = get_viewport().get_mouse_position()
		position = mous_pos
		emitting = true
