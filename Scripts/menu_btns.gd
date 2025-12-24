extends Control

func _ready() -> void:
	_set_to_positions()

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
	var runs_count = Stats_Profiler._get_value("runs_count")
	Stats_Profiler._set_value("runs_count", 1 + runs_count)
	Stats_Profiler._save_statistic()
	
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	get_tree().change_scene_to_file("res://Scenes/maps/plains_game.tscn")

func _set_to_positions():
	var screen_size := DisplayServer.window_get_size()
	var visible_weight = screen_size.x / $"../../Camera2D".zoom.y

	$menu.global_position.x = (1920 + ((visible_weight - 1920) / 2)) - 20
	$links.global_position.x = (0 - (visible_weight - 1920) / 2) + 20

func _open() -> void:
	visible = true
	$"../AnimationPlayer".play_backwards("hide")

func _close() -> void:
	$"../AnimationPlayer".play("hide")

func _on_statistic_btn_pressed() -> void:
	_close()
	$"../../StatisticGUI"._open()

func _on_settings_btn_pressed() -> void:
	_close()
	$"../../SettingsGUI"._open()

func _on_skins_btn_pressed() -> void:
	_close()
	$"../../SkinSelect/AnimationPlayer".play("open")

func _on_shop_btn_pressed() -> void:
	$"../../music anim".play("new_animation")
	$"../../ShopGUI/AnimationPlayer".play_backwards("close")
	
	
