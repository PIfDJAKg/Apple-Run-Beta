extends CharacterBody2D

@export var skin_name := "yellow"
@export var JUMP_VELOCITY := -1200
var hindrances: Array[String] = ["rock", "log", "run_npc", "stump"]
var jumps_count := 0
var dead: bool = false
var paused: bool = false

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("restart"):
		GlobalScript.stop_game = false
		get_tree().reload_current_scene()

func _physics_process(delta: float) -> void:
	if not GlobalScript.stop_game:
		if not is_on_floor():
			velocity += get_gravity() * delta * 4

		if Input.is_action_pressed("ui_accept") and is_on_floor():
			velocity.y = JUMP_VELOCITY
			$Sprite.play("jump")
			jumps_count += 1
		elif is_on_floor():
			$Sprite.play("run")
		
		if velocity.y > 0:
			$Sprite.play("fall")
		move_and_slide()

func _on_area_collision_body_entered(body: Node2D) -> void:
	if body.name.to_lower() in hindrances:
		GlobalScript.stop_game = true
		dead = true
		$Sprite.play("damage")
		$"../../Music/AnimationPlayer".play("music_off")
		await get_tree().create_timer(2).timeout
		$"../../UI/Dead_menu"._open()
