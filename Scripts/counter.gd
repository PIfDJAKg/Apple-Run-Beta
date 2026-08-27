extends Control

var count: int = 0
var actual_record: int = 0
var new_record: bool = false
var GoldenFont = preload("res://assets/textures/UI/AppleRuGoldenFont.png")
var DefaultFont = load("res://assets/textures/UI/AppleRunFont.png")

func _ready() -> void:
	_update_counter_position()
	$Counter.label_settings.font = DefaultFont
	# Получение рекорда игрока
	actual_record = Stats_Profiler._get_value("record")

# Позиционирование с боку экрана
func _update_counter_position() -> void:
	# Получение камеры
	var camera: Camera2D = $"../../..".find_child("Camera")
	
	if camera:
		# Рассчет позиции
		var screen_size := DisplayServer.window_get_size()
		var visible_weight = screen_size.x / camera.zoom.y

		$Image.global_position.x = (0 - (visible_weight - 1920) / 2) + 32
		$Counter.global_position.x = (0 - (visible_weight - 1920) / 2) + 130
		
# Обновление текстуры
func _update_texture() -> void:
	if !new_record:
		new_record = true
		$Image/AnimationPlayer.play("new_record")
		$Image/AnimatedSprite2D.play("gold")
		$"../new_record_text/AnimationPlayer".play("new_record")
		$Image/DeadParticles.emitting = true
		$Image/AudioStreamPlayer.play()
		$Counter.label_settings.font = GoldenFont

# Функция для изменения счета
func _update_count(much:int) -> void:
	if not GlobalScript.stop_game:
		# Изменение счета
		count += much
		var string_count: String = str(count)
		
		# Добавление недостающих нулей
		while len(string_count) < 10:
			string_count = "*" + string_count
		
		GlobalScript.new_record_count = count
		# Обновление текстуры по надобности
		if count > actual_record:
			actual_record = count
			Stats_Profiler._set_value("record", actual_record)
			Stats_Profiler._save_statistic()
			_update_texture()
		
		$Counter.text = string_count

# Изменение счета по таймеру
func _on_timer_timeout() -> void:
	_update_count(1)
