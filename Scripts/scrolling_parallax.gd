extends Node2D

@export var base_scale := 600

@export_category("layers")
@export_range(0, 2, 0.01) var Clouds_one: float = 1
@export_range(0, 2, 0.01) var Clouds_two: float = 1
@export_range(0, 2, 0.01) var Mountains: float = 1
@export_range(0, 2, 0.01) var Hills_one: float = 1
@export_range(0, 2, 0.01) var Trees_one: float = 1
@export_range(0, 2, 0.01) var Hills_two: float = 1
@export_range(0, 2, 0.01) var Hills_three: float = 1
@export_range(0, 2, 0.01) var Hills_four: float = 1

func _ready() -> void:
	_change_scale()
	
func _process(delta: float) -> void:
	if GlobalScript.stop_game and $"Clouds 1".autoscroll.x != 0:
		$"Clouds 1".autoscroll.x = 0
		$"Clouds 2".autoscroll.x = 0
		$"Mountains".autoscroll.x = 0
		$"Hills 1".autoscroll.x = 0
		$Trees.autoscroll.x = 0
		$"Hills 2".autoscroll.x = 0
		$"Hills 3".autoscroll.x = 0
		$"Hills 4".autoscroll.x = 0
	elif $"Clouds 1".autoscroll.x == 0:
		_change_scale()
	
	var details = SaveConfigurations._get_value("detail")
	$"Hills 3/BackStones".visible = details
	$Trees/Sprite2D.visible = details
	$Trees/Sprite2D2.visible = details
	$Trees/Sprite2D3.visible = details
	
		
func _change_scale() -> void:
	$"Clouds 1".autoscroll.x = -base_scale * Clouds_one
	$"Clouds 2".autoscroll.x = -base_scale * Clouds_two
	$"Mountains".autoscroll.x = -base_scale * Mountains
	$"Hills 1".autoscroll.x = -base_scale * Hills_one
	$Trees.autoscroll.x = -base_scale * Trees_one
	$"Hills 2".autoscroll.x = -base_scale * Hills_two
	$"Hills 3".autoscroll.x = -base_scale * Hills_three
	$"Hills 4".autoscroll.x = -base_scale * Hills_four
