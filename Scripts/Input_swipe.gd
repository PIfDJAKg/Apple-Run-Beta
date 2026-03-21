extends Node2D

var lenght = 10
var startPos: Vector2
var curPos: Vector2
var swiping: bool = false
var y_direction


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("mouse_jump"):
		if !swiping:
			swiping = true
			startPos = get_global_mouse_position()
	if Input.is_action_pressed("mouse_jump"):
		if swiping:
			curPos = get_global_mouse_position()
			if startPos.y > curPos.y:
				y_direction = false
			elif startPos.y < curPos.y:
				y_direction = true
			
			if startPos.distance_to(curPos) <= lenght:
				swiping = false
				y_direction = null
			
	else:
		swiping = false
		y_direction = null

func get_swipe() -> Array:
	var array_return = [
		y_direction,
		startPos,
		curPos
	]
	return array_return
