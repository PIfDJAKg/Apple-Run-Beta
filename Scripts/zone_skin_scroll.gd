extends Control

var skins_directory = DirAccess.open("res://skins")
const SKIN_BUTTON = preload("res://Scenes/ui/skin_button.tscn")

var rich_text := ""
func rprint(text:String) -> void:
	rich_text = rich_text + "\n" + text
	$"../../RichTextLabel".text = rich_text


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	getting_skins()

func getting_skins(): #поиск файлов карт в файлах игрыэ
	# с приоритетом скины
	for i in range(DirAccess.get_files_at("res://skins").size()):
		skins_directory.list_dir_begin() #пролистывание директории
		var skin_name = skins_directory.get_next() #выбор следующего файла и запись в переменную
		rprint(skin_name)
		skin_name = skin_name.replace(".remap", "")
		while skin_name != "": #начало цикла
			if load("res://skins/" + skin_name.replace(".remap", "")).index == i: 
				skin_name = skin_name.replace(".remap", "")
				create_new_skin_button_preorety(skin_name)
				break
			skin_name = skins_directory.get_next() #выбор следующего файла и запись в переменную
		skins_directory.list_dir_end() #окончание пролистывания
	
	# Без преоритета скины
	for i in range(DirAccess.get_files_at("res://skins").size()):
		skins_directory.list_dir_begin() #пролистывание директории
		var skin_name = skins_directory.get_next()
		skin_name = skin_name.replace(".remap", "")
		while skin_name != "": #начало цикла
			rprint("res://skins/" + skin_name.replace(".remap", ""))
			if load("res://skins/" + skin_name.replace(".remap", "")).index == i:
				skin_name = skin_name.replace(".remap", "")
				create_new_skin_button(skin_name)
				break
			skin_name = skins_directory.get_next() #выбор следующего файла и запись в переменную
		skins_directory.list_dir_end()
	
	$ScrollContainer/Container.custom_minimum_size.y += 29
	
func create_new_skin_button_preorety(skin_name:String) -> void:
	skin_name = skin_name.replace(".remap", "")
	var skin_file = load("res://skins/" + skin_name.replace(".tres", "") + ".tres")
	if skin_file.purchased:
		if skin_file.preorety:
			add_skin_to_list(skin_file, skin_name)

func create_new_skin_button(skin_name:String) -> void:
	skin_name = skin_name.replace(".remap", "")
	var skin_file: skinfile = load("res://skins/" + skin_name.replace(".tres", "") + ".tres")
	if skin_file.purchased:
		if !skin_file.preorety:
			add_skin_to_list(skin_file, skin_name)
		
func add_skin_to_list(skin_file:skinfile, skin_name:String) -> void:
	var button := SKIN_BUTTON.instantiate()
	
	button.connect("button_pressed", Callable($"../..", "_skin_select"))
	var last_child = $ScrollContainer/Container.get_child($ScrollContainer/Container.get_child_count() - 1)
	button.position.x = 20
		
	if last_child:
		button.position.y += 29 + last_child.position.y
		
	rprint(skin_name.replace(".tres", ""))
	skin_name = skin_name.replace(".remap", "")
		
	button.skin_name = skin_name.replace(".tres", "")
	$ScrollContainer/Container.add_child(button)
	
	if last_child:
		$ScrollContainer/Container.custom_minimum_size.y = 29 + last_child.position.y


func _on_h_slider_value_changed(value: float) -> void:
	#$ScrollContainer.scroll_vertical = ($ScrollContainer/Container.custom_minimum_size.y / 100) * (100 - value)
	$ScrollContainer.scroll_vertical = ($ScrollContainer/Container.custom_minimum_size.y / 100) * (100 - value)
	print($ScrollContainer.scroll_vertical)
	print(value)
	
func  _process(delta: float) -> void:
	$"../HSlider".value = 100 - ($ScrollContainer.scroll_vertical / ($ScrollContainer/Container.custom_minimum_size.y / 100))
