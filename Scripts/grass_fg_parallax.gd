extends Node2D

var scroll_speed: int

func _ready() -> void:
	if SaveConfigurations._get_value("detail"):
		$Parallax2D/Grass2.visible = true
	else:
		$Parallax2D/Grass2.visible = false

func _process(delta: float) -> void:
	if GlobalScript.stop_game and $Parallax2D.autoscroll.x != 0:
		scroll_speed = $Parallax2D.autoscroll.x
		$Parallax2D.autoscroll.x = 0
		
	elif $Parallax2D.autoscroll.x == 0:
		$Parallax2D.autoscroll.x = scroll_speed 
