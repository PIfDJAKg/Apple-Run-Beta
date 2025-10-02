extends Node2D

func _on_texture_button_toggled(toggled_on: bool) -> void:
	if toggled_on:
		$AnimatedSprite2D.play("close")
		$"../Buttons".visible = false
		$"../ColorRect".visible = false
	else:
		$AnimatedSprite2D.play_backwards("close")
		$"../Buttons".visible = true
		$"../ColorRect".visible = true
