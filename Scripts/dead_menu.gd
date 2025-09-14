extends Node2D

func _on_retry_pressed() -> void:
	GlobalScript.stop_game = false
	get_tree().reload_current_scene()



func _on_back_pressed() -> void:
	GlobalScript.stop_game = false
	get_tree().change_scene_to_file("res://Scenes/ui/main_menu.tscn")
