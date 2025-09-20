extends Control

func _ready() -> void:
	_update_position()
	_update_stats()

# Обновление значений
func _update_stats() -> void:
	var time_on_game: Dictionary = _get_time_in_game_dict()
	var record_text: String = str(Stats_Profiler._get_value("record"))
	
	while len(time_on_game["seconds"]) < 2:
		time_on_game["seconds"] = "0" + time_on_game["seconds"]
	while len(time_on_game["minutes"]) < 2:
		time_on_game["minutes"] = "0" + time_on_game["minutes"]
	while len(time_on_game["hours"]) < 2:
		time_on_game["hours"] = "0" + time_on_game["hours"]
	
	$Buttons/Stats_texts/Time_on_game.text = time_on_game["hours"] + " " + time_on_game["minutes"] + " " + time_on_game["seconds"]
	
	while len(record_text) < 9:
		record_text = "0" + record_text
	
	$Buttons/Stats_texts/Record.text = record_text
	$Buttons/Stats_texts/Runs_count.text = str(Stats_Profiler._get_value("runs_count"))
	$Buttons/Stats_texts/Jumps_count.text = str(Stats_Profiler._get_value("jumps_count"))
	$Buttons/Stats_texts/Money_collected.text = str(Stats_Profiler._get_value("money_collected"))
	$Buttons/Stats_texts/Shifrators_found.text = str(Stats_Profiler._get_value("shifrators_found"))
	$Buttons/Stats_texts/Skins_count.text = str(Stats_Profiler._get_value("skins_count"))

func _get_time_in_game_dict() -> Dictionary:
	var seconds: int = int(Stats_Profiler._get_value("time_on_game"))
	var minutes: int = seconds / 60
	var hours: int = minutes / 60
	
	minutes = minutes - (hours * 60)
	seconds = seconds - ((minutes * 60) + ((hours * 60) * 60))
	print(minutes)
	print(seconds)
	
	var time_dict: Dictionary = {
		"seconds": str(seconds),
		"minutes": str(minutes),
		"hours": str(hours)
		}
	return time_dict

# Позиционирование на экране
func _update_position() -> void:
	var screen_size := DisplayServer.window_get_size()
	var visible_weight = screen_size.x / $"../Camera2D".zoom.y
	
	# Вычисление позиции
	$Buttons.global_position.x = (960 + ((visible_weight - 1920) / 2)) - 696


func _on_back_btn_pressed() -> void:
	$"../MenuGUI".visible = true
	$".".visible = false
	$"../SettingsGUI".visible = false
