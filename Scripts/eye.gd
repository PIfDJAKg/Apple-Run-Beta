extends Node2D

func _on_texture_button_toggled(toggled_on: bool) -> void:
	if toggled_on:
		$AnimatedSprite2D.play("close")
		#$"../AnimationPlayer".play_backwards("open")
		if $"..".settings_opened:
			$"../../SettingsGUI"._close()
			$"../blur_close".play("close")
		else:
			$"../blur_close".play("close")
			$"../AnimationPlayer".play("close_ui")
	else:
		$AnimatedSprite2D.play_backwards("close")
		if $"..".settings_opened:
			$"../../SettingsGUI"._open()
			$"../blur_close".play_backwards("close")
		else:
			$"../AnimationPlayer".play_backwards("close_ui")
			$"../blur_close".play_backwards("close")
