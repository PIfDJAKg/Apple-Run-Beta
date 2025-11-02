extends Node2D

var settings_opened: bool = false

func _ready() -> void:
	_set_to_positions()
	# Сброс позиций и значений
	$AnimationPlayer.play("RESET")
	$Eye_view.play("RESET")

# Перезагрузка игры
func _on_retry_pressed() -> void:
	var runs_count = Stats_Profiler._get_value("runs_count")
	Stats_Profiler._set_value("runs_count", 1 + runs_count)
	Stats_Profiler._save_statistic()
	
	GlobalScript.reset_all_properties()
	
	GlobalScript.stop_game = false
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	get_tree().reload_current_scene()

# Вернуться в меню
func _on_back_pressed() -> void:
	GlobalScript.stop_game = false
	get_tree().change_scene_to_file("res://Scenes/ui/main_menu.tscn")

# Открытие Меню смерти
func _open() -> void:
	visible = true
	$AnimationPlayer.play("open")
	$Eye_view.play("eye_open")
	_update_texts()

# Обновления текста статистик
func _update_texts() -> void:
	var count: String = str(GlobalScript.new_record_count)
	var record: String = str(Stats_Profiler._get_value("record"))
	
	# Добавление недостающих нулей
	while len(count) < 9:
		count = "0" + count
	while len(record) < 9:
		record = "0" + record
	print("count: " + count)
	$Buttons/texts/count.text = count
	$Buttons/texts/record.text = record
	
	# Проверка побил ли игрок свой рекорд
	if GlobalScript.new_record_count >= Stats_Profiler._get_value("record"):
		$"Buttons/Ups".visible = false
		$"Buttons/New_record!".visible = true
	else:
		$"Buttons/Ups".visible = true
		$"Buttons/New_record!".visible = false
		
# Позиционирование менюшки
func _set_to_positions():
	var screen_size := DisplayServer.window_get_size()
	var visible_weight = screen_size.x / $"../../Camera".zoom.y
	
	global_position.x = (1920 + ((visible_weight - 1920) / 2)) - 23
	$Eye/AnimatedSprite2D.global_position.x = (0 - (visible_weight - 1920) / 2) - 60

func _on_settings_pressed() -> void:
	$AnimationPlayer.play("close_ui")
	settings_opened = true
	$"../SettingsGUI"._open()
