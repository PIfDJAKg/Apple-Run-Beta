extends Control

var skin_selected: String

func _skin_select(skin_name: String, skin_file: skinfile) -> void:
	skin_name = skin_name.replace(".remap", "")
	if skin_file is skinfile:
		skin_name = skin_name.replace(".remap", "")
		$player/Player.skin_name = skin_name
		skin_selected = skin_name
		$player/Player._update_skin()
func _on_back_pressed() -> void:
	$AnimationPlayer.play("hide")
	$"../MenuGUI/Buttons"._open()

func _on_equip_pressed() -> void:
	for i in $buttons/Zone/ScrollContainer/Container.get_children():
		i.queue_free()
	SaveConfigurations._set_value("skin", skin_selected)
	SaveConfigurations._save_config_file()
	_reload()
	
func _reload() -> void:
	await get_tree().create_timer(0.025).timeout
	$buttons/Zone/ScrollContainer/Container.custom_minimum_size.y = 0
	$buttons/Zone.getting_skins()
