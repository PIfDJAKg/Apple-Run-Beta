extends Node2D

@export var base_scale := 600

@export_category("layers")
@export_range(0, 2, 0.01) var Clouds_one: float = 1
@export_range(0, 2, 0.01) var Clouds_two: float = 1
@export_range(0, 2, 0.01) var Mountains: float = 1
@export_range(0, 2, 0.01) var Hills_one: float = 1
@export_range(0, 2, 0.01) var Hills_two: float = 1
@export_range(0, 2, 0.01) var Hills_three: float = 1
@export_range(0, 2, 0.01) var Hills_four: float = 1

func _ready() -> void:
	_change_scale()
	
func _change_scale() -> void:
	$"Clouds 1".autoscroll.x = -base_scale * Clouds_one
	$"Clouds 2".autoscroll.x = -base_scale * Clouds_two
	$"Mountains".autoscroll.x = -base_scale * Mountains
	$"Hills 1".autoscroll.x = -base_scale * Hills_one
	$"Hills 2".autoscroll.x = -base_scale * Hills_two
	$"Hills 3".autoscroll.x = -base_scale * Hills_three
	$"Hills 4".autoscroll.x = -base_scale * Hills_four
