extends Node2D

@export var base_speed: int = 700
var speed_addition: int = 0

func _process(delta: float) -> void:
	speed_addition = $"..".speed_addition
	if GlobalScript.stop_game and $Parallax2D.autoscroll.x != 0:
		$Parallax2D.autoscroll.x = 0
	else:
		chenge_speed()
	
	$Parallax2D/Grass2.visible = SaveConfigurations._get_value("detail")

func chenge_speed() -> void:
	$Parallax2D.autoscroll.x = -(base_speed + speed_addition)
