extends Control

var money: int = 0

func _ready() -> void:
	_update_counter_position()

# Позиционирование с боку экрана
func _update_counter_position() -> void:
	# Получение камеры
	var camera: Camera2D = $"../../..".find_child("Camera")
	
	if camera:
		# Рассчет позиции
		var screen_size := DisplayServer.window_get_size()
		var visible_weight = screen_size.x / camera.zoom.y

		$Control.global_position.x = (0 - (visible_weight - 1920) / 2) + 42

func add_money_to_count(count: int) -> void:
	money += count
	var money_text := str(money)
	
	while money_text.length() < 6:
		money_text = "*" + money_text
	
	$Control/Label.text = money_text
