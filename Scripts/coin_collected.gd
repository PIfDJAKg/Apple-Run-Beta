extends Control

func _ready() -> void:
	$AnimationPlayer.play("collect")
	await get_tree().create_timer(2.1).timeout
	queue_free()
