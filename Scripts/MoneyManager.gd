extends Node

var save_path = "user://save.tres"
var money_count = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if FileAccess.file_exists(save_path):
		money_count = load_file()
		print("money_count" + str(money_count))
	else:
		create_file()
		money_count = load_file()

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("super_money_code"):
		money_count += 500
		save_file()
		print("Money cheat used")

func create_file() -> void:
	var file = FileAccess.open(save_path, FileAccess.WRITE)
	file.store_32(0)
	if !file:
		print("Ошибка открытия: " + str(file.get_open_error()))

func load_file() -> int:
	var file = FileAccess.open(save_path, FileAccess.READ)
	file.seek(0) # возвращаем курсор в начало файла
	var read = file.get_32()
	return read

func save_file() -> void:
	var file = FileAccess.open(save_path, FileAccess.WRITE)
	file.store_32(money_count)
