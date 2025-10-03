extends Node2D

func _process(delta: float) -> void:
	var details = SaveConfigurations._get_value("detail")
	$Hill_3/BackStones.visible = details
	$Ground/Grass2.visible = details
	$Ground/Grass.visible = details
	
	
