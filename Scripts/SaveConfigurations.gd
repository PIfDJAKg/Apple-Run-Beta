extends Node

var config_file := ConfigFile.new()
var config_file_path := "user://config/config.cfg"

func _ready() -> void:
	print(OS.get_user_data_dir())
	if !FileAccess.file_exists(config_file_path):
		_create_config_file()
	else:
		config_file.load(config_file_path)

func _create_config_file() -> void:
	config_file.set_value("Config", "fullscreen", true)
	config_file.save(config_file_path)

func _save_config_file() -> void:
	config_file.save(config_file_path)

func _set_value(key:String, value) -> void:
	config_file.set_value("Game", key, value)

func _get_value(key:String):
	var value = config_file.get_value("Game", key)
	return value
	
func _load_config():
	config_file.load(config_file_path)
