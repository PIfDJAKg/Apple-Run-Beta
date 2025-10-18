extends Node2D

@export var skin_name: String
var skin_enabled_texture_x: int = 175
var skin_disabled_texture_x: int = 164
var skin_file
signal button_pressed

func _ready() -> void:
	$star_Button.connect("pressed", _preorety_button_pressed)
	$Control/select.connect("pressed", _select_button_pressed)
	print(skin_name)
	skin_file = load("res://skins/" + skin_name + ".tres")
	
	$Control/icon.texture = skin_file.logo_texture
	$Control/Text.texture = skin_file.text_texture
	$Control/Text.position.x = 0 + (skin_file.text_texture.region.size.x / 2)
	
	if skin_file.preorety:
		$star_Button/Star.texture.region.position.x = skin_enabled_texture_x
	else:
		$star_Button/Star.texture.region.position.x = skin_disabled_texture_x

func save_skin_file() -> void:
	ResourceSaver.save(skin_file, "res://skins/" + skin_name + ".tres")

func _select_button_pressed() -> void:
	# испускаем сигнал о выборе скина, и передаем название и файл скина
	button_pressed.emit(skin_name, skin_file)

func _preorety_button_pressed() -> void:
	skin_file.preorety = !skin_file.preorety
	
	if skin_file.preorety:
		$star_Button/Star.texture.region.position.x = skin_enabled_texture_x
	else:
		$star_Button/Star.texture.region.position.x = skin_disabled_texture_x
	
	save_skin_file()
