extends Node

var config_file := ConfigFile.new()
var config_file_path := "user://config.cfg"

var default_values := {
	"sound":0,
	"music":-6,
	"detail":true,
	"hitboxes":false,
	"v-sync":true,
	"view-fps":false,
	"social-and-news":true,
	"skin":"green"
}

func _ready() -> void:
	print(OS.get_user_data_dir())
	if !FileAccess.file_exists(config_file_path):
		_create_config_file()
	else:
		config_file.load(config_file_path)

func _set_default_values() -> void:
	config_file.set_value("Config", "sound", default_values["sound"])
	config_file.set_value("Config", "music", default_values["music"])
	config_file.set_value("Config", "detail", default_values["detail"])
	config_file.set_value("Config", "hitboxes", default_values["hitboxes"])
	config_file.set_value("Config", "v-sync", default_values["v-sync"])
	config_file.set_value("Config", "view-fps", default_values["view-fps"])
	config_file.set_value("Config", "social-and-news", default_values["social-and-news"])

func _create_config_file() -> void:
	_set_default_values()
	config_file.save(config_file_path)

func _get_keys() -> Array:
	_load_config()
	var keys_dict = config_file.get_section_keys("Config")
	return keys_dict

func _reset_config() -> void:
	_set_default_values()
	config_file.save(config_file_path)

func _save_config_file() -> void:
	config_file.save(config_file_path)

func _set_value(key:String, value) -> void:
	config_file.set_value("Config", key, value)

func _get_value(key:String):
	_load_config()
	var value = config_file.get_value("Config", key)
	print("getting " + key + " value: " + str(value))
	if value == null:
		value = default_values[key]
		config_file.save(config_file_path)
	return value
	
func _load_config():
	config_file.load(config_file_path)
