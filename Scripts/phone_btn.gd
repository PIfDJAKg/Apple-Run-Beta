extends Node2D

func _on_texture_button_pressed() -> void:
	Input.action_press("jump")
	await get_tree().create_timer(0.01).timeout
	Input.action_release("jump")
