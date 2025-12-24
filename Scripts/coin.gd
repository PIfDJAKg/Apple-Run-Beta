extends Node2D

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name.to_lower() == "player":
		global_position.x -= 1200
		MoneyManager.money_count += 1
		Stats_Profiler._increase_key_value("money_collected", 1)
		body._collect_money()
