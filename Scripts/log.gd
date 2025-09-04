extends Node2D

@export var SPEED: int = 380

func _process(delta: float) -> void:
	if not GlobalScript.stop_game:
		if global_position.x >= -300:
			global_position.x -= SPEED * delta
	elif $Sprite.is_playing():
		$Sprite.stop()
