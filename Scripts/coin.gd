extends Node2D

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name.to_lower() == "player":
		global_position.x -= 1200
		body._collect_money()
