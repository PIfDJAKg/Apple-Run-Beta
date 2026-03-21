extends TextureButton

func _ready() -> void:
	update_position_on_screen()

func update_position_on_screen() -> void:
	# Получение камеры
	var camera: Camera2D = $"../../..".find_child("Camera")
	
	if camera:
		# Рассчет позиции
		var screen_size := DisplayServer.window_get_size()
		var visible_weight = screen_size.x / camera.zoom.y

		global_position.x = (1920 + ((visible_weight - 1920) / 2)) - 120

func _on_pressed() -> void:
	$"../../Pause_menu".open()
