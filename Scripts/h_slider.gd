extends HSlider

func _ready() -> void:
	value_changed.connect(_value_changed)
	$HSlider.value_changed.connect(_other_value_changed)

func _value_changed(new_value: float) -> void:
	$HSlider.value = new_value

func _other_value_changed(new_value: float) -> void:
	value = new_value
