extends TextureButton

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	toggled.connect(_toggled_button)
	if button_pressed:
		$AnimatedSprite2D.play("on")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _toggled_button(toggled_on:bool) -> void:
	if toggled_on:
		$AnimatedSprite2D.play("on")
	else:
		$AnimatedSprite2D.play_backwards("on")
