extends Node2D

func _on_texture_button_toggled(toggled_on: bool) -> void:
	if toggled_on:
		$AnimatedSprite2D.play("close")
		#$"../AnimationPlayer".play_backwards("open")
		if $"..".settings_opened:
			print('sineP')
			$"../../SettingsGUI"._close()
			$"../blur_close".play("close")
		else:
			print('Penis')
			$"../blur_close".play("close")
			$"../AnimationPlayer".play("close_ui")
	else:
		$AnimatedSprite2D.play_backwards("close")
		if $"..".settings_opened:
			print('Xyi')
			$"../../SettingsGUI"._open()
			$"../blur_close".play_backwards("close")
		else:
			print('iyX')
			$"../AnimationPlayer".play_backwards("close_ui")
			$"../blur_close".play_backwards("close")
