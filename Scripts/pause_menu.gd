extends Node2D

var settings_opened: bool = false
var opened: bool = false
var closing: bool = false

func _ready() -> void:
	_set_to_positions()
	# Сброс позиций и значений
	$AnimationPlayer.play("RESET")
	$Eye_view.play("RESET")

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("escape"):
		if !GlobalScript.player_dead:
			if !opened:
				open()
			elif !closing:
				close()

# Перезагрузка игры
func _on_retry_pressed() -> void:
	GlobalScript.reset_all_properties()
	
	GlobalScript.stop_game = false
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	get_tree().reload_current_scene()

# Вернуться в меню
func _on_back_pressed() -> void:
	GlobalScript.stop_game = false
	get_tree().change_scene_to_file("res://Scenes/ui/main_menu.tscn")

# Открытие Меню смерти
func open() -> void:
	if !GlobalScript.player_dead:
		opened = true
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		GlobalScript.stop_game = true
		visible = true
		$AnimationPlayer.play("open")
		$Eye_view.play("eye_open")

func close() -> void:
	closing = true
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	$AnimationPlayer.play_backwards("open")
	$Eye_view.play_backwards("eye_open")
	await get_tree().create_timer(1).timeout
	visible = false
	GlobalScript.stop_game = false
	opened = false
	closing = false
		
# Позиционирование менюшки
func _set_to_positions():
	var screen_size := DisplayServer.window_get_size()
	var visible_weight = screen_size.x / $"../../Camera".zoom.y
	
	global_position.x = (1920 + ((visible_weight - 1920) / 2)) - 23
	$Eye/AnimatedSprite2D.global_position.x = (0 - (visible_weight - 1920) / 2) - 60

func _on_settings_pressed() -> void:
	$AnimationPlayer.play("close_ui")
	settings_opened = true
	$"../SettingsGUI"._open()

func _on_continue_pressed() -> void:
	if !GlobalScript.player_dead:
		close()
