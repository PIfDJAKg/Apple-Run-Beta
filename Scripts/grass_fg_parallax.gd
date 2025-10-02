extends Node2D

var scroll_speed: int

func _process(delta: float) -> void:
	if GlobalScript.stop_game and $Parallax2D.autoscroll.x != 0:
		scroll_speed = $Parallax2D.autoscroll.x
		$Parallax2D.autoscroll.x = 0
		
	elif $Parallax2D.autoscroll.x == 0:
		$Parallax2D.autoscroll.x = scroll_speed 
	
	$Parallax2D/Grass2.visible = SaveConfigurations._get_value("detail")
