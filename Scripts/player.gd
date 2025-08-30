extends CharacterBody2D

@export var skin_name := "yellow"
@export var JUMP_VELOCITY := -1200
var hindrances: Array[String] = ["rock", "log", "orange"]
var jumps_count := 0

func _physics_process(delta: float) -> void:
	#$"../../shadow/Shadow2".position.x = position.y
	if not is_on_floor():
		velocity += get_gravity() * delta * 4

	if Input.is_action_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		#$AnimatedSprite2D.play("jump")
		jumps_count += 1
	elif is_on_floor():
		$Sprite.play("run")
	
	#if velocity.y > 0:
		#$AnimatedSprite2D.play("fall")
	move_and_slide()
