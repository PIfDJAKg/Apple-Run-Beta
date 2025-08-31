extends Control

#Закрытие игры
func _on_exit_btn_pressed() -> void:
	get_tree().quit()

#Открытие ссылки тгк
func _on_telegram_btn_pressed() -> void:
	OS.shell_open("https://t.me/AppleRunTheGame")

#Открытие ссылки ютуб
func _on_you_tube_btn_pressed() -> void:
	OS.shell_open("https://www.youtube.com/@ndeshka")

#Запуск игры
func _on_play_btn_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/maps/plains_game.tscn")
