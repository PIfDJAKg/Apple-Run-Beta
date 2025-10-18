extends AnimatedSprite2D

@export var Parrots := ["Snejiki", "Layma", "Kesha"]

func _ready() -> void:
	randomize()
	var parrots_index := randi_range(0, 2)
	$".".play(Parrots[parrots_index])
	
	await get_tree().create_timer(80).timeout
	queue_free()

func _on_timer_timeout() -> void:
	global_position.x -= 3.3333333 * 5
