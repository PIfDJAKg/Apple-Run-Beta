extends Node2D

@export var SPEED: int = 380
var speed_addition: int = 0

func _process(delta: float) -> void:
	if not GlobalScript.stop_game:
		if global_position.x >= -900:
			speed_addition = $"../../..".speed_addition / 2
			global_position.x -= (SPEED + speed_addition) * delta
	elif $Sprite.is_playing():
		$Sprite.stop()
