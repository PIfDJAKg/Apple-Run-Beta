extends Control

var skin_selected: String

func _ready() -> void:
	$buttons/discription/icon/image.texture = $player/Player/Sprite.sprite_frames.logo_texture
	$buttons/discription/Name_Label.text = $player/Player/Sprite.sprite_frames.skin_name
	match $player/Player/Sprite.sprite_frames.rare:
		0:
			$buttons/discription/Rare_Label.text = "Обычный Скин"
		1:
			$buttons/discription/Rare_Label.text = "Эпический Скин"
		2:
			$buttons/discription/Rare_Label.text = "Легендарный Скин"
		3:
			$buttons/discription/Rare_Label.text = "Мифический Скин"

func _skin_select(skin_name: String, skin_file: skinfile) -> void:
	skin_name = skin_name.replace(".remap", "")
	if skin_file is skinfile:
		skin_name = skin_name.replace(".remap", "")
		$player/Player.skin_name = skin_name
		skin_selected = skin_name
		$buttons/discription/icon/image.texture = skin_file.logo_texture
		$buttons/discription/Name_Label.text = skin_file.skin_name
		match skin_file.rare:
			0:
				$buttons/discription/Rare_Label.text = "Обычный Скин"
			1:
				$buttons/discription/Rare_Label.text = "Эпический Скин"
			2:
				$buttons/discription/Rare_Label.text = "Легендарный Скин"
			3:
				$buttons/discription/Rare_Label.text = "Мифический Скин"
		
		$player/Player._update_skin()
		
func _on_back_pressed() -> void:
	$"../MenuGUI".visible = true
	$AnimationPlayer.play("hide")
	$"../MenuGUI/Buttons"._open()

func _on_equip_pressed() -> void:
	for i in $buttons/Zone/ScrollContainer/Container.get_children():
		i.queue_free()
	SaveConfigurations._set_value("skin", skin_selected)
	SaveConfigurations._save_config_file()
	_reload()
	
func _reload() -> void:
	for child in $buttons/Zone/ScrollContainer/Container.get_children():
		child.queue_free()
	await get_tree().create_timer(0.025).timeout
	$buttons/Zone/ScrollContainer/Container.custom_minimum_size.y = 0
	$buttons/Zone.getting_skins()
