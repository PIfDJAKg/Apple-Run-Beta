extends Node2D

func _process(delta: float) -> void:
	if GlobalScript.stop_game and $FG.autoscroll.x != 0:
		$FG.autoscroll.x = 0
