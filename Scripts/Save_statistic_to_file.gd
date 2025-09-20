extends Node

var statistic := ConfigFile.new()
var statistic_file_path := "user://statistic.apll"

func _ready() -> void:
	if !FileAccess.file_exists(statistic_file_path):
		_create_file()
	else:
		_load_statistic()

# Called when the node enters the scene tree for the first time.
func _create_file() -> void:
	statistic.set_value("Statistic", "record", 0)
	statistic.set_value("Statistic", "jump_count", 0)
	statistic.save(statistic_file_path)
	
func _save_statistic() -> void:
	statistic.save(statistic_file_path)
	
func _load_statistic() -> void:
	statistic.load(statistic_file_path)
	
func _set_value(key:String, value) -> void:
	statistic.set_value("Statistic", key, value)
	
func _get_value(key:String):
	var value = statistic.get_value("Statistic", key)
	
	if value:
		return value
	else:
		statistic.set_value("Statistic", key, 0)
		statistic.save(statistic_file_path)
		return 0
