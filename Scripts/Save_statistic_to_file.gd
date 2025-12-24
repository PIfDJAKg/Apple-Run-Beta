extends Node

var statistic := ConfigFile.new()
var statistic_file_path := "user://statistic.apll"

func _ready() -> void:
	if !FileAccess.file_exists(statistic_file_path):
		_create_file()
	else:
		_load_statistic()
	#print(statistic.get_section_keys("Statistic"))

# Called when the node enters the scene tree for the first time.
func _create_file() -> void:
	statistic.set_value("Statistic", "record", 0)
	statistic.set_value("Statistic", "jump_count", 0)
	statistic.set_value("Statistic", "money_collected", 0)
	statistic.set_value("Statistic", "shifrators_found", 0)
	statistic.set_value("Statistic", "skins_count", 0)
	statistic.set_value("Statistic", "runs_count", 0)

func _reset_all() -> void:
	for key in statistic.get_section_keys("Statistic"):
		statistic.set_value("Statistic", key, 0)

# увеличивает рекорд на заданное значение
func _increase_key_value(key: String, value) -> void:
	var past_value = _get_value(key)
	_set_value(key, past_value + value)

func _save_statistic() -> void:
	statistic.save(statistic_file_path)
	
func _load_statistic() -> void:
	statistic.load(statistic_file_path)
	
func _set_value(key:String, value) -> void:
	statistic.set_value("Statistic", key, value)
	
func _get_value(key:String):
	#print(statistic.get_section_keys("Statistic"))
	var value = statistic.get_value("Statistic", key)
	
	if value:
		return value
	else:
		statistic.set_value("Statistic", key, 0)
		statistic.save(statistic_file_path)
		return 0
