extends Label


func _process(delta: float) -> void:
	if visible and Input.is_key_pressed(KEY_R):
		get_tree().current_scene.restart_game()
		
