extends Control

const COIN_COLLECTED = preload("res://Scenes/other/coin_collected.tscn")

func spawn_coin(player_pos) -> void:
	randomize()
	var coin := COIN_COLLECTED.instantiate()
	var rand_x_offset = randf_range(-30, 30)
	var rand_y_offset = randf_range(-30, 30)
	coin.global_position = Vector2(rand_x_offset, rand_y_offset)
	add_child(coin)
