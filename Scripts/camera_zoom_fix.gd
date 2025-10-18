extends Camera2D

func _ready() -> void:
	# Получение разрешения экрана
	var new_zoom_value := DisplayServer.window_get_size().y / 1080.0
	# Зум экрана в зависимости от размера
	zoom = Vector2(new_zoom_value, new_zoom_value)
	
func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("sicret_key_bind"):
		rotate(180)

# Кароче заготовка режима на первое апреля, что бы камера крутилась
#func _process(delta: float) -> void:
	#rotation += 0.003 
