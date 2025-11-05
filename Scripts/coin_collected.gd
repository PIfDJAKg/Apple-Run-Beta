extends Control

func _process(delta: float) -> void:
	global_position = global_position.lerp($"../../Money_bar/Control/Marker".global_position, 0.2)
	if (global_position - $"../../Money_bar/Control/Marker".global_position) <= Vector2(20, 20) and $Control:
		global_position = $"../../Money_bar/Control/Marker".global_position
		$"../../Money_bar".add_money_to_count(1)
		$Control.queue_free()
		$DeadParticles.emitting = true
		await get_tree().create_timer(0.5).timeout
		queue_free()

#func _ready() -> void:
	#$AnimationPlayer.play("collect")
	#await get_tree().create_timer(2.1).timeout
	#queue_free()
