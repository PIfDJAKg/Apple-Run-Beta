extends Node2D

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name.to_lower() == "player":
		Stats_Profiler._increase_key_value("shifrators_found", 1)
