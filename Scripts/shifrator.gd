extends Node2D

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name.to_lower() == "player":
		Stats_Profiler._increase_key_value("shifrators_found", 1)

func randomize_skin() -> void:
	randomize()
	var index = randi_range(0, 12)
	
	$Shifrator_Bez_SMS_PNG_Apple_com.texture.region.position.x = 0
	$Shifrator_Bez_SMS_PNG_Apple_com.texture.region.position.x += (22 * index)
	print("shidrator: " + str(22 * index))
