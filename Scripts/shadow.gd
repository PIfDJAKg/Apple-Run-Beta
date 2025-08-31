extends Node2D

func _process(delta: float) -> void:
	pass
	$Sprite2D.position.x = $"../player/Player".position.y
