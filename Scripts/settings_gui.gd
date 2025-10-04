extends Control

var parameter_values: Dictionary = {}
var new_values: Dictionary = {}

func _ready() -> void:
	update_values()
	write_values_to_dict()
	check_on_changes()

func write_new_values_to_dict() -> void:
	new_values.clear()
	for toggle in $Buttons/toggles.get_children():
		if toggle is TextureButton:
			new_values.get_or_add(toggle.name, toggle.button_pressed)
		elif toggle is HSlider:
			new_values.get_or_add(toggle.name, toggle.value)
	
	print(new_values)

func write_values_to_dict() -> void:
	parameter_values.clear()
	for key in SaveConfigurations._get_keys():
		parameter_values.get_or_add(key, SaveConfigurations._get_value(key))
	
	print(parameter_values)

func update_values() -> void:
	$Buttons/toggles/sound.value = SaveConfigurations._get_value("sound")
	$Buttons/toggles/music.value = SaveConfigurations._get_value("music")
	$Buttons/toggles/detail.button_pressed = SaveConfigurations._get_value("detail")
	$Buttons/toggles/hitboxes.button_pressed = SaveConfigurations._get_value("hitboxes")
	$"Buttons/toggles/v-sync".button_pressed = SaveConfigurations._get_value("v-sync")
	$"Buttons/toggles/view-fps".button_pressed = SaveConfigurations._get_value("view-fps")
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Sounds"), $Buttons/toggles/sound.value)
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Music"), $Buttons/toggles/music.value)


func _close() -> void:
	$AnimationPlayer.play("hide")

func _open() -> void:
	visible = true
	$AnimationPlayer.play_backwards("hide")

func _on_back_pressed() -> void:
	var parent_node = $".".get_parent()
	while parent_node.get_parent() and parent_node.get_parent().name != "root":
		parent_node = parent_node.get_parent()
	
	if parent_node.name == "MainMenu":
		$"../MenuGUI/Buttons"._open()
		_close()
	elif parent_node.name == "Plains_Game":
		_close()
		$"../Dead_menu".settings_opened = false
		$"../Dead_menu/AnimationPlayer".play_backwards("close_ui")
 
func _on_sound_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Sounds"), value)
	
func _on_music_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Music"), value)
	
func _on_select_pressed() -> void:
	SaveConfigurations._set_value("sound", $Buttons/toggles/sound.value)
	SaveConfigurations._set_value("music", $Buttons/toggles/music.value)
	SaveConfigurations._set_value("detail", $Buttons/toggles/detail.button_pressed)
	SaveConfigurations._set_value("hitboxes", $Buttons/toggles/hitboxes.button_pressed)
	SaveConfigurations._set_value("v-sync", $"Buttons/toggles/v-sync".button_pressed)
	SaveConfigurations._set_value("view-fps", $"Buttons/toggles/view-fps".button_pressed)
	SaveConfigurations._save_config_file()
	write_values_to_dict()
	check_on_changes()
	
func _on_reset_pressed() -> void:
	SaveConfigurations._reset_config()
	update_values()

func check_on_changes() -> void:
	var numb_of_not_chenged: int = 0
	write_new_values_to_dict()
	for key in SaveConfigurations._get_keys():
		if parameter_values.get_or_add(key) == new_values.get_or_add(key):
			numb_of_not_chenged += 1

	if numb_of_not_chenged == 6:
		$Buttons/Select.disabled = true
	elif numb_of_not_chenged < 6:
		$Buttons/Select.disabled = false


func _on_update_timer_timeout() -> void:
	check_on_changes()
