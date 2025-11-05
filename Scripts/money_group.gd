extends Node2D

# Called when the node enters the scene tree for the first time.
func replace_moneys() -> void:
	var money_pos := Vector2(0, 0)
	for i in get_children():
		if i is Node2D:
			i.position = money_pos
			if money_pos.x < 468.0:
				money_pos.x += 117
			else:
				money_pos.x = 0
				money_pos.y -= 117
