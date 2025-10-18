extends Control

func _ready() -> void:
	if SaveConfigurations._get_value("view-fps"):
		visible = true
	else:
		visible = false
	update_position_on_screen()

func _process(delta: float) -> void:
	$Label2.text = str(int(Engine.get_frames_per_second())) + " fps"
	update_color()
	
func update_color() -> void:
	var fps := int(Engine.get_frames_per_second())
	print(fps)
	if fps <= 15:
		$Label2.label_settings.font_color = Color("ff8b93")
	elif fps >= 16 and fps <= 35:
		$Label2.label_settings.font_color = Color("feae46")
	else:
		$Label2.label_settings.font_color = Color("ffffff")
	
func update_position_on_screen() -> void:
	# Получение камеры
	var camera: Camera2D = $"../../..".find_child("Camera")
	
	if camera:
		# Рассчет позиции
		var screen_size := DisplayServer.window_get_size()
		var visible_weight = screen_size.x / camera.zoom.y

		$Label2.global_position.x = (1920 + ((visible_weight - 1920) / 2)) - 415
