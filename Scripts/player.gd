extends CharacterBody2D

@export var skin_name := "green"
@export var JUMP_VELOCITY := -1200
@export var sprite_speed: float = 1
var sprite_speed_addition: float = 0
var hindrances: Array[String] = ["rock", "log", "run_npc", "run_npc_2", "stump"]
var dead: bool = false
var jumps: int = 0

func _ready() -> void:
	$Sprite.speed_scale = sprite_speed
	GlobalScript.player_dead = false
	
	if SaveConfigurations._get_value("v-sync") == true:
		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_ENABLED)
	else:
		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
	
	if SaveConfigurations._get_value("hitboxes"):
		var tree: SceneTree = get_tree()
		tree.debug_collisions_hint = true
	else:
		var tree: SceneTree = get_tree()
		tree.debug_collisions_hint = false
	
	skin_name = SaveConfigurations._get_value("skin")
	_update_skin()
	
func _collect_money() -> void:
	$"../../UI/GUI_main/collect_coin".spawn_coin(global_position)

func _update_skin() -> void:
	var selected_skin = load("res://skins/" + skin_name + ".tres")
	
	if selected_skin != null:
		$Sprite.sprite_frames = selected_skin
		
func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("restart"):
		GlobalScript.stop_game = false
		Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
		get_tree().reload_current_scene()

func _process(delta: float) -> void:
	if !dead:
		if GlobalScript.stop_game and $Sprite.is_playing():
			$Sprite.speed_scale = 0
		elif !$Sprite.is_playing():
			$Sprite.speed_scale = sprite_speed + sprite_speed_addition

func _physics_process(delta: float) -> void:
	# 1. Позицию по X проверяем всегда
	if position.x != 0:
		position.x = 0

	# 2. Все расчеты движения и СКОРОСТИ делаем ТОЛЬКО если игра идет
	if not GlobalScript.stop_game:
		# Считываем ускорение из узла уровня только во время активной игры
		if "speed_addition" in $"../..":
			sprite_speed_addition = $"../..".speed_addition / 1000
		
		# Обновляем скорость анимации спрайта
		$Sprite.speed_scale = sprite_speed + sprite_speed_addition
		
		# Логика прыжков и падения
		if (Input.is_action_just_pressed("jump") or Input.is_action_just_pressed("mouse_jump")) and not is_on_floor():
			jerk()
		elif not is_on_floor():
			velocity += get_gravity() * delta * 4
			
		if Input.is_action_pressed("jump") and is_on_floor():
			get_viewport().gui_release_focus()
			jump()
		elif Input.is_action_pressed("mouse_jump") and is_on_floor() and get_tree().current_scene.name == "Plains_Game":
			jump()
		elif is_on_floor():
			$Sprite.play("run")
		
		if velocity.y > 0:
			$Sprite.play("fall")
			
		move_and_slide()
	else:
		# Если игра остановлена, но игрок мертв — даем анимации урона проиграться
		if dead:
			$Sprite.speed_scale = sprite_speed + sprite_speed_addition
		else:
			# Если это просто обычная пауза — останавливаем анимацию
			$Sprite.speed_scale = 0

func jerk() -> void:
	velocity.y = -JUMP_VELOCITY

func jump() -> void:
	velocity.y = JUMP_VELOCITY
	$Sprite.play("jump")
	jumps += 1

func _on_area_collision_body_entered(body: Node2D) -> void:
	if body.name.to_lower() in hindrances:
		GlobalScript.stop_game = true
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		GlobalScript.player_dead = true
		dead = true
		$Sprite.play("damage")
		_save_statistic(jumps)
		MoneyManager.save_file()
		$"../../Music/AnimationPlayer".play("music_off")
		$Sprite.speed_scale = sprite_speed + sprite_speed_addition
		await get_tree().create_timer(2).timeout
		$"../../UI/Dead_menu"._open()

func _save_statistic(value) -> void:
	Stats_Profiler._increase_key_value("jump_count", value)
	Stats_Profiler._save_statistic()

func _on_time_in_game_timeout() -> void:
	if !GlobalScript.stop_game:
		Stats_Profiler._increase_key_value("time_on_game", 1)
	
