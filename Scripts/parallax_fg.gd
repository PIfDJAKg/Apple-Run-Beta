extends Node2D

var scroll_speed: int

func _process(delta: float) -> void:
	if GlobalScript.stop_game and $FG.autoscroll.x != 0:
		scroll_speed = $FG.autoscroll.x
		$FG.autoscroll.x = 0
		
	elif $FG.autoscroll.x == 0:
		$FG.autoscroll.x = scroll_speed 
	
	$FG/Grass.visible = SaveConfigurations._get_value("detail")
