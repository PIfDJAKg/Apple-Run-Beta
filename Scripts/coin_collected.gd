extends Control

func _process(delta: float) -> void:
	global_position = global_position.lerp($"../../Money_bar/Control/Label".global_position, 0.1)
	if (global_position - $"../../Money_bar/Control/Label".global_position) <= Vector2(20, 20):
		$"../../Money_bar".add_money_to_count(1)
		queue_free()


#func _ready() -> void:
	#$AnimationPlayer.play("collect")
	#await get_tree().create_timer(2.1).timeout
	#queue_free()
