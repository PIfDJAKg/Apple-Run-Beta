extends Node2D


const MAX_ADDITION: int = 350
var speed_addition: int = 0


func _ready() -> void:
	DiscordRcpStart.set_plains_state()

func _on_speed_add_timer_timeout() -> void:
	if speed_addition <= MAX_ADDITION:
		speed_addition += 5
