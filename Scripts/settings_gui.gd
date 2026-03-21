extends Control

var parameter_values: Dictionary = {}
var new_values: Dictionary = {}
var values_chenged: int = 0

func _ready() -> void:
	update_values()
	write_values_to_dict()
	check_on_changes()
	write_values_to_dict()

func write_values_to_dict() -> void:
	parameter_values.clear()
	for toggle in $Buttons/toggles.get_children():
		if toggle is Slider:
			parameter_values.get_or_add(toggle.name, toggle.value)
		else:
			parameter_values.get_or_add(toggle.name, toggle.button_pressed)

func write_new_values_to_dict() -> void:
	new_values.clear()
	for toggle in $Buttons/toggles.get_children():
		if toggle is Slider:
			new_values.get_or_add(toggle.name, toggle.value)
		else:
			new_values.get_or_add(toggle.name, toggle.button_pressed)

func update_sliders():
	var music = SaveConfigurations._get_value("music")
	var sound = SaveConfigurations._get_value("sound")
	while $Buttons/toggles/sound.value != sound or $Buttons/toggles/music.value != music:
		await get_tree().create_timer(0.01).timeout
		if $Buttons/toggles/sound.value < sound:
			$Buttons/toggles/sound.value += 1
		elif $Buttons/toggles/sound.value > sound:
			$Buttons/toggles/sound.value -= 1
			
		if $Buttons/toggles/music.value < music:
			$Buttons/toggles/music.value += 1
		elif $Buttons/toggles/music.value > music:
			$Buttons/toggles/music.value -= 1
		
	if $Buttons/toggles/sound.value > SaveConfigurations._get_value("sound"):
		$Buttons/toggles/sound.value = SaveConfigurations._get_value("sound")
	if $Buttons/toggles/music.value > SaveConfigurations._get_value("music"):
		$Buttons/toggles/music.value = SaveConfigurations._get_value("music")
	
	
func update_values() -> void:
	update_sliders()
	$Buttons/toggles/detail.button_pressed = SaveConfigurations._get_value("detail")
	$Buttons/toggles/hitboxes.button_pressed = SaveConfigurations._get_value("hitboxes")
	$"Buttons/toggles/v-sync".button_pressed = SaveConfigurations._get_value("v-sync")
	$"Buttons/toggles/view-fps".button_pressed = SaveConfigurations._get_value("view-fps")
	$"Buttons/toggles/social-and-news".button_pressed = SaveConfigurations._get_value("social-and-news")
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
	
	if values_chenged > 0:
		to_last()
	
	if parent_node.name == "MainMenu":
		$"../MenuGUI/Buttons"._open()
		_close()
	elif parent_node.name == "Plains_Game":
		_close()
		if $"../Dead_menu".settings_opened:
			$"../Dead_menu".settings_opened = false
			$"../Dead_menu/AnimationPlayer".play_backwards("close_ui")
		elif $"../Pause_menu".settings_opened:
			$"../Pause_menu".settings_opened = false
			$"../Pause_menu/AnimationPlayer".play_backwards("close_ui")
 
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
	SaveConfigurations._set_value("social-and-news", $"Buttons/toggles/social-and-news".button_pressed)
	SaveConfigurations._save_config_file()
	write_values_to_dict()
	check_on_changes()
	
func _on_reset_pressed() -> void:
	reset()

func reset():
	SaveConfigurations._reset_config()
	update_values()

func to_last():
	update_values()

func check_on_changes() -> void:
	var chenged: int = 0
	write_new_values_to_dict()
	for toggle in $Buttons/toggles.get_children():
		if parameter_values[toggle.name] != new_values[toggle.name]:
			chenged += 1
	if chenged == 0:
		$Buttons/Select.disabled = true
		values_chenged = 0
	elif chenged > 0:
		$Buttons/Select.disabled = false
		values_chenged = chenged
		


func _on_update_timer_timeout() -> void:
	check_on_changes()
