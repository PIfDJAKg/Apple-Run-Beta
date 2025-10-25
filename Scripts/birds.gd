extends Node2D

@export var SPEED := 55
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = SaveConfigurations._get_value("detail")
	
	global_position.x = -1500

func _process(delta: float) -> void:
	visible = SaveConfigurations._get_value("detail")
	
	global_position.x += SPEED * delta
	if global_position.x > 2200:
		global_position.x = -1000
