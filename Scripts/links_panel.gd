extends Control

func _ready() -> void:
	_on_update_timer_timeout()

func _on_update_timer_timeout() -> void:
	if not SaveConfigurations._get_value("social-and-news"):
		visible = false
	else:
		visible = true
