extends Control

func _on_back_pressed() -> void:
	$"../MenuGUI".visible = true
	$".".visible = false
	$"../StatisticGUI".visible = false
