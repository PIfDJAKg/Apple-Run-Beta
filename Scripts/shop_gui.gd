extends Control

const json_save_path: String = 'user://ssave.json'
const skins_directory: String = 'res://skins/'
var used_skin_textures: Array = []
var json_data: Dictionary = {
	"date":"",
	"skins":{
		"0":"",
		"1":"",
		"2":"",
		"3":"",
		"4":"",
		"5":""
	}
}


func _on_back_pressed() -> void:
	$"../MenuGUI".visible = true
	$AnimationPlayer.play("close")
	var directory = ResourceLoader.list_directory(skins_directory)
	directory = ResourceLoader.list_directory(skins_directory)
	$"../music anim".play_backwards("new_animation")

func _process(delta: float) -> void:
	upd_update_button()

func time_to_seconds(time:Dictionary) -> int:
	var seconds = time["hour"] * 3600 + time["minute"] * 60 + time["second"]
	return seconds

func seconds_to_time(seconds:int) -> Dictionary:
	var hour: int = seconds / 3600
	var minute: int = (seconds - hour * 3600) / 60
	var second: int = (seconds - hour * 3600 - minute * 60)
	return {"hour":hour, "minute":minute, "second":second}

func get_time_before_upd() -> Dictionary:
	var time = Time.get_time_dict_from_system(true)
	var day_on_seconds = 86400
	var seconds_before = day_on_seconds - time_to_seconds(time)
	return seconds_to_time(seconds_before)

func time_to_string(time:Dictionary) -> String:
	var hour_str = str(time["hour"])
	if hour_str.length() < 2:
		hour_str = "0" + hour_str
		
	var minute_str = str(time["minute"])
	if minute_str.length() < 2:
		minute_str = "0" + minute_str
		
	var second_str = str(time["second"])
	if second_str.length() < 2:
		second_str = "0" + second_str
		
	var str_time:String = hour_str + ":" + minute_str + ":" + second_str
	return str_time

func upd_update_button() -> void:
	var time = get_time_before_upd()
	$mainGUI/update_prices/Label.text = "Обновить | " + time_to_string(time)

func _ready() -> void:
	var json = JSON.new()
	var file = FileAccess.open(json_save_path, FileAccess.READ)
	if file:
		# Декодировка текста
		var decrypted_file_text = AesEncrypter.decrypt(file.get_as_text())
		print("load " + decrypted_file_text)
		var error = json.parse(decrypted_file_text)
		if error == OK:
			json_data = json.data
			file.close()
			
			var date = get_date()
			if json_data["date"] != date:
				reload_skins()
			else:
				load_json_skins()
		else: 
			reload_skins()
			print("Ошибка парсинга")
	else: 
		reload_skins()
		print("Не удалось загрузить файл")
	
	load_moneys()
		
func save_json_skins():
	json_data["date"] = get_date()
	var file = FileAccess.open(json_save_path, FileAccess.WRITE)
	var json_string = JSON.stringify(json_data, "\t")
	var encrypted_string = AesEncrypter.encrypt(json_string)
	print("save " + encrypted_string)
	file.store_string(encrypted_string)
	file.close()

func load_json_skins():
	used_skin_textures.clear()
	var skins = []
	for i in range(6):
		var control = $mainGUI/skins.get_child(i)
		var skin: Sprite2D = control.get_child(0)
		skin.texture = AtlasTexture.new()
		skins.append(skin)

	for skin_index in json_data["skins"]:
		var skin_path
		var skin_name = json_data["skins"][skin_index]
		if skin_name == null:
			skin_path = "res://null_skin.tres"
		else:
			skin_path = "res://skins/" + skin_name + ".tres"
		
		load_custom_skin(skins[int(skin_index)], int(skin_index), skin_path)
		
func load_custom_skin(skin, file_index, skin_path):
	var price_lable = $mainGUI/prices.get_child(file_index).get_child(1)
	var sell_lable = $mainGUI/prices.get_child(file_index).get_child(3)
	var price_sprite = $mainGUI/prices.get_child(file_index).get_child(0)
	var sell_sprite = $mainGUI/prices.get_child(file_index).get_child(2)
	
	print("TRY LOAD: " + skin_path)
	var skin_file = load(skin_path)
	if skin_file == null:
		skin_file = load(skin_path + ".remap")
	
	if skin_file.purchased:
		skin_file = load("res://null_skin.tres")
		if skin_file == null:
			skin_file = load("res://null_skin.tres.remap")
		price_sprite.visible = false
		price_lable.visible = false
		sell_sprite.visible = false
		sell_lable.visible = false
	
	var price = 1000
	var sell = 999
	var rarity = skin_file.rare
	if rarity != 0:
		price = rarity * 500
	
	randomize()
	if file_index > 2:
		randomize()
		var sell_procent = generate_sell(skin_file)  # randi_range(3, 10)
		sell = price - ((price / 100) * sell_procent)
		sell_lable.text = str(sell)
	else:
		sell_lable.visible = false
		sell_sprite.visible = false
		
	price_lable.text = str(price)
	skin.texture = skin_file.idle_texture
	
func load_moneys() -> void:
	MoneyManager.load_file()
	var get1_money = MoneyManager.money_count
	var moneys_text: String = str(get1_money)
	while len(str(moneys_text)) < 7:
		moneys_text = "0" + str(moneys_text)
	$mainGUI/Moneys/MoneyCountBar.text = moneys_text

func reload_skins() -> void:
	used_skin_textures.clear()
	for i in range(6):
		var control = $mainGUI/skins.get_child(i)
		var skin: Sprite2D = control.get_child(0)
		skin.texture = AtlasTexture.new()
		load_skin(skin, i)
	save_json_skins()
		
func get_day() -> int:
	# Функция для получения текущего дня по utc
	# Получаем дату в словаре
	var date = Time.get_date_dict_from_system(true)
	# Получаем день из словаря
	var day = date["day"]
	return day # Возвращаем день
	
func get_month() -> int:
	# Функция для получения текущего месяца по utc
	# Получаем дату в словаре
	var date = Time.get_date_dict_from_system(true)
	# Получаем месяц из словаря
	var day = date["day"]
	return day # Возвращаем месяц

func get_date() -> String:
	# Функция для получения текущей даты по utc
	# Получаем дату в словаре
	var date_dict = Time.get_date_dict_from_system(true)
	# Слаживам в строку типа dd.mm.yyyy
	var date = str(date_dict["day"]) + "." + str(date_dict["month"]) + "." + str(date_dict["year"])
	return date # Возвращаем строу

func generate_sell(skin:skinfile) -> int:
	var date_day = get_day()  # Получаем текущий день
	var date_month = get_month()
	var index = skin.index  # Получаем индекс скина
	var rarity = skin.rare  # Получаем редкость скина от 1 до 3
	var len = len(skin.skin_name)  # Получаем длинну имени скина
	var sell = (date_day / 2) + (index / 20) + (date_month / 3) + (len / 3) + (rarity / 2)  # Высчитываем скидку
	while sell > 15:
		sell = sell / 2  # Делим на 2 пока не будет меньше 15
	if sell < 3:
		sell = 3  # Если меньше 3 приравниваем трем
		
	return int(sell)  # Возвращаем скидку

func load_skin(skin: Sprite2D, file_index) -> void:
	var directory = ResourceLoader.list_directory(skins_directory)
	
	var price_lable = $mainGUI/prices.get_child(file_index).get_child(1)
	var sell_lable = $mainGUI/prices.get_child(file_index).get_child(3)
	var price_sprite = $mainGUI/prices.get_child(file_index).get_child(0)
	var sell_sprite = $mainGUI/prices.get_child(file_index).get_child(2)
	
	randomize()
	var skins_count = directory.size() - 1
	var rand_index: int = randi_range(0, skins_count)
	print("debug" + str(skins_count))
	var skin_file: skinfile = load(skins_directory + directory[rand_index].replace('.remap', ""))
	if skin_file == null:
		skin_file = load(skins_directory + directory[rand_index] + ".remap")
	var trys: int = 0
	var skin_name = directory[rand_index].replace(".tres", "")
	skin_name = skin_name.replace('.remap', "")
	
	while skin_file.purchased or skin_file.idle_texture in used_skin_textures or skin_name in json_data["skins"]:
		if trys == 50 or skins_count == -1:
			skin_file = load("res://null_skin.tres")
			if skin_file == null:
				skin_file = load("res://null_skin.tres.remap")
			price_sprite.visible = false
			price_lable.visible = false
			sell_sprite.visible = false
			sell_lable.visible = false
			skin_name = null
			break
		else:
			rand_index = randi_range(0, skins_count)
			skin_file = load(skins_directory + directory[rand_index].replace('.remap', ""))
			if skin_file == null:
				skin_file = load(skins_directory + directory[rand_index] + ".remap")
			skin_name = directory[rand_index].replace(".tres", "")
			trys += 1
	
	json_data["skins"][str(file_index)] = skin_name
	var price = 1000
	var sell = 999
	var rarity = skin_file.rare
	if rarity != 0:
		price = rarity * 500
	
	randomize()
	if file_index > 2:
		randomize()
		var sell_procent = generate_sell(skin_file)  # randi_range(3, 10)
		sell = price - ((price / 100) * sell_procent)
		sell_lable.text = str(sell)
	else:
		sell_lable.visible = false
		sell_sprite.visible = false
		
	price_lable.text = str(price)
	
	skin.texture = skin_file.idle_texture
	used_skin_textures.append(skin_file.idle_texture)

func buy_skin(index:int):
	var skin_name = json_data["skins"][str(index - 1)]
	if skin_name != null:
		var price_lable = $mainGUI/prices.get_child(index - 1).get_child(1)
		var sell_lable = $mainGUI/prices.get_child(index - 1).get_child(3)
		var price_sprite = $mainGUI/prices.get_child(index - 1).get_child(0)
		var sell_sprite = $mainGUI/prices.get_child(index - 1).get_child(2)
		var skin_sprite = $"mainGUI/skins".get_child(index - 1).get_child(0)
		var price: int
		if sell_sprite.visible:
			price = int(sell_lable.text)
		else:
			price = int(price_lable.text)
		MoneyManager.load_file()
		var money = MoneyManager.money_count
		if money >= price:
			var skin: skinfile = load("res://skins/" + skin_name + ".tres")
			if skin == null:
				skin = load("res://skins/" + skin_name + ".tres.remap")
			if skin and skin.purchased == false:
				skin.purchased = true
				ResourceSaver.save(skin, "res://skins/" + skin_name + ".tres")
				MoneyManager.money_count -= price
				MoneyManager.save_file()
				load_moneys()
				price_lable.visible = false
				sell_lable.visible = false
				price_sprite.visible = false
				sell_sprite.visible = false
				var null_skin: skinfile = load("res://null_skin.tres")
				if null_skin == null:
					null_skin = load("res://null_skin.tres.remap")
				print(null_skin.idle_texture)
				skin_sprite.texture = null_skin.idle_texture
				$"../SkinSelect"._reload()
				
func _on_update_prices_pressed() -> void:
	reload_skins()
