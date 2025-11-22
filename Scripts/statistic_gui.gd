extends Control

func _ready() -> void:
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
	
	$Buttons/Stats_texts/Time_on_game.text = time_on_game["hours"] + "ч " + time_on_game["minutes"] + " / " + time_on_game["seconds"] + " / "
	
	while len(record_text) < 9:
		record_text = "0" + record_text
	
	$Buttons/Stats_texts/Record.text = record_text
	$Buttons/Stats_texts/Runs_count.text = str(Stats_Profiler._get_value("runs_count"))
	$Buttons/Stats_texts/Jumps_count.text = str(Stats_Profiler._get_value("jump_count"))
	$Buttons/Stats_texts/Money_collected.text = str(Stats_Profiler._get_value("money_collected"))
	$Buttons/Stats_texts/Shifrators_found.text = str(Stats_Profiler._get_value("shifrators_found"))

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

func _close() -> void:
	$AnimationPlayer.play("hide")

func _open() -> void:
	visible = true
	$AnimationPlayer.play_backwards("hide")

func _on_back_btn_pressed() -> void:
	$"../MenuGUI/Buttons"._open()
	_close()

func _on_reset_btn_pressed() -> void:
	$Buttons/apply_reset/AnimationPlayer.play_backwards("close")

func _on_back_btn_window_pressed() -> void:
	$Buttons/apply_reset/AnimationPlayer.play("close")

func _on_reset_btn_window_pressed() -> void:
	Stats_Profiler._reset_all()
	_update_stats()
	$Buttons/apply_reset/AnimationPlayer.play("close")
