extends Node

var stop_game := false
var new_record_count := 0
var runs_count := 0
var shifratorov_finded := 0
var player_dead: bool = false

func reset_all_properties() -> void:
	stop_game = false
	new_record_count = 0
	runs_count = 0
	shifratorov_finded = 0
