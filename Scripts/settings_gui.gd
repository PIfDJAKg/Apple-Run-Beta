extends Control

func _ready() -> void:
	update_values()

func update_values() -> void:
	$Buttons/toggles/Sound.value = SaveConfigurations._get_value("sound")
	$Buttons/toggles/Music.value = SaveConfigurations._get_value("music")
	$Buttons/toggles/Details.button_pressed = SaveConfigurations._get_value("detail")
	$Buttons/toggles/Hitbox.button_pressed = SaveConfigurations._get_value("hitboxes")
	$"Buttons/toggles/V-sync".button_pressed = SaveConfigurations._get_value("v-sync")
	$"Buttons/toggles/show-fps".button_pressed = SaveConfigurations._get_value("view-fps")
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Sounds"), $Buttons/toggles/Sound.value)
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Music"), $Buttons/toggles/Music.value)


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
	SaveConfigurations._set_value("sound", $Buttons/toggles/Sound.value)
	SaveConfigurations._set_value("music", $Buttons/toggles/Music.value)
	SaveConfigurations._set_value("detail", $Buttons/toggles/Details.button_pressed)
	SaveConfigurations._set_value("hitboxes", $Buttons/toggles/Hitbox.button_pressed)
	SaveConfigurations._set_value("v-sync", $"Buttons/toggles/V-sync".button_pressed)
	SaveConfigurations._set_value("view-fps", $"Buttons/toggles/show-fps".button_pressed)
	SaveConfigurations._save_config_file()

func _on_reset_pressed() -> void:
	SaveConfigurations._reset_config()
	update_values()
