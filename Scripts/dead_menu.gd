extends Node2D

func _ready() -> void:
	_set_to_positions()
	$AnimationPlayer.play("disable_blure")

func _on_retry_pressed() -> void:
	GlobalScript.stop_game = false
	get_tree().reload_current_scene()

func _on_back_pressed() -> void:
	GlobalScript.stop_game = false
	get_tree().change_scene_to_file("res://Scenes/ui/main_menu.tscn")

func _open() -> void:
	visible = true
	$AnimationPlayer.play("open")

func _set_to_positions():
	var screen_size := DisplayServer.window_get_size()
	var visible_weight = screen_size.x / $"../../Camera".zoom.y
	
	global_position.x = (1920 + ((visible_weight - 1920) / 2)) - 23
