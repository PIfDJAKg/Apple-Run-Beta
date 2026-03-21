extends Node2D

@export var base_speed: int = 700
var speed_addition: int = 0

func _process(delta: float) -> void:
	speed_addition = $"..".speed_addition
	if GlobalScript.stop_game and $FG.autoscroll.x != 0:
		$FG.autoscroll.x = 0
	else:
		chenge_speed()
	
	$FG/Grass.visible = SaveConfigurations._get_value("detail")

func chenge_speed() -> void:
	$FG.autoscroll.x = -(base_speed + speed_addition)
	
