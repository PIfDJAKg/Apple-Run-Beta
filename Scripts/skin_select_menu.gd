extends Control

var skin_selected: String

func _ready() -> void:
	$buttons/discription/icon/image.texture = $player/Player/Sprite.sprite_frames.logo_texture
	$buttons/discription/name.texture = $player/Player/Sprite.sprite_frames.text_texture
	$buttons/discription/name.position.x = 25 + ($buttons/discription/name.texture.region.size.x * 3)
	$buttons/discription/name.position.y = 210.18 - ($buttons/discription/name.texture.region.size.y * 3)
	

func _skin_select(skin_name: String, skin_file: skinfile) -> void:
	skin_name = skin_name.replace(".remap", "")
	if skin_file is skinfile:
		skin_name = skin_name.replace(".remap", "")
		$player/Player.skin_name = skin_name
		skin_selected = skin_name
		$buttons/discription/icon/image.texture = skin_file.logo_texture
		$buttons/discription/name.texture = skin_file.text_texture
		$buttons/discription/name.position.x = 25 + ($buttons/discription/name.texture.region.size.x * 3)
		
		$buttons/discription/name.position.y = 210.18 - ($buttons/discription/name.texture.region.size.y * 3)
		
		print($buttons/discription/name.position.y)
		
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
