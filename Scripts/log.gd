extends Node2D

@export var SPEED: int = 380
var speed_addition: int = 0

func _process(delta: float) -> void:
	if not GlobalScript.stop_game:
		if $Sprite.speed_scale == 0:
			$Sprite.speed_scale = 1
			
		if global_position.x >= -900:
			speed_addition = $"../../..".speed_addition / 2
			global_position.x -= (SPEED + speed_addition) * delta
	elif $Sprite.speed_scale > 0:
		$Sprite.speed_scale = 0
