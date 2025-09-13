extends Camera2D

func _ready() -> void:
	# Получение разрешения экрана
	var new_zoom_value := DisplayServer.window_get_size().y / 1080.0
	# Зум экрана в зависимости от размера
	zoom = Vector2(new_zoom_value, new_zoom_value)
	print(str(zoom) + " " + str(new_zoom_value))
