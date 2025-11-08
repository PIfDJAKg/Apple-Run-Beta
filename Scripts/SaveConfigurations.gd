extends Node

var config_file := ConfigFile.new()
var config_file_path := "user://config.cfg"

func _ready() -> void:
	print(OS.get_user_data_dir())
	if !FileAccess.file_exists(config_file_path):
		_create_config_file()
	else:
		config_file.load(config_file_path)

func _create_config_file() -> void:
	config_file.set_value("Config", "sound", 0)
	config_file.set_value("Config", "music", -6)
	config_file.set_value("Config", "detail", true)
	config_file.set_value("Config", "hitboxes", false)
	config_file.set_value("Config", "v-sync", true)
	config_file.set_value("Config", "view-fps", false)
	config_file.set_value("Config", "social-and-news", true)

func _get_keys() -> Array:
	_load_config()
	var keys_dict = config_file.get_section_keys("Config")
	return keys_dict

func _reset_config() -> void:
	config_file.set_value("Config", "sound", 0)
	config_file.set_value("Config", "music", -6)
	config_file.set_value("Config", "detail", true)
	config_file.set_value("Config", "hitboxes", false)
	config_file.set_value("Config", "v-sync", true)
	config_file.set_value("Config", "view-fps", false)
	config_file.set_value("Config", "social-and-news", true)
	config_file.save(config_file_path)

func _save_config_file() -> void:
	config_file.save(config_file_path)

func _set_value(key:String, value) -> void:
	config_file.set_value("Config", key, value)

func _get_value(key:String):
	_load_config()
	var value = config_file.get_value("Config", key)
	return value
	
func _load_config():
	config_file.load(config_file_path)
