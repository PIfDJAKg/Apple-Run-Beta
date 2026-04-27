extends Node2D

var cooldown := false

@export var objects_on_scene: Array[Node]
@export var hiden_objects: Array[Node]
@export var move_speed: int = 600
var earse_objects_list: Array[Node] = []

func _ready() -> void:
	_spawn_new_rock()

func _clear_object_list() -> void:
	for earsed_object in earse_objects_list:
		objects_on_scene.erase(earsed_object)
		hiden_objects.append(earsed_object)
	earse_objects_list.clear()

func _spawn_coin(coin_position) -> void:
	randomize()
	if randi_range(0, 2) == 0: 
		var coin := _get_some_hidden_object("coin")
		if coin:
			coin.global_position = coin_position

func _spawn_coin_group() -> void:
	if !cooldown:
		cooldown = true
		$cooldown_timer.start(1.5)
		
		var money_group := _get_some_hidden_object("money_group")
		if money_group:
			money_group.replace_moneys()
			money_group.global_position = $objects.global_position + Vector2(0, -24)
		
		$Objects_Spawn_Timer.wait_time = 2
		$Objects_Spawn_Timer.start()

func _spawn_new_stump() -> void:
	if !cooldown:
		cooldown = true
		$cooldown_timer.start(1.2)
		
		var stump := _get_some_hidden_object("stump")
		if stump:
			stump.global_position = $objects.global_position + Vector2(210, 0)
			_spawn_coin( $objects.global_position + Vector2(130, -120))
		
		$Objects_Spawn_Timer.wait_time = 1.6
		$Objects_Spawn_Timer.start()
	
func _spawn_new_rock() -> void:
	if cooldown == false:
		cooldown = true
		$cooldown_timer.start(0.6)
		
		randomize()
		var rock := _get_random_hidden_object("rock")
		if rock:
			rock.global_position = $objects.global_position
			match randi_range(0, 2):
				0: 
					_spawn_coin( $objects.global_position + Vector2(130, -24))
				1: 
					_spawn_coin( $objects.global_position + Vector2(-160, -24))
				2: 
					_spawn_coin( $objects.global_position + Vector2(0, -160))
				
		$Objects_Spawn_Timer.wait_time = randf_range(0.6, 1.3)
		$Objects_Spawn_Timer.start()

func _spawn_new_log() -> void:
	if !cooldown:
		cooldown = true
		$cooldown_timer.start(0.6)
		
		var log_obj := _get_some_hidden_object("log")
		
		if log_obj:
			log_obj.global_position = $objects.global_position + Vector2(1300, 0)
			
			var sign_obj := _get_some_hidden_object("sign")
			sign_obj.global_position = $objects.global_position
			
			$Objects_Spawn_Timer.wait_time = 2.0
			$Objects_Spawn_Timer.start()
		else:
			$Objects_Spawn_Timer.wait_time = 0.2
			$Objects_Spawn_Timer.start()

func _spawn_new_shifrator() -> void:
	var shifrator_obj := _get_some_hidden_object("shifrator")
	shifrator_obj.randomize_skin()
	shifrator_obj.global_position = $objects.global_position
	
	randomize()
	$Objects_Spawn_Timer.wait_time = randf_range(0.6, 1.3)
	$Objects_Spawn_Timer.start()
	
func _spawn_new_npc() -> void:
	if !cooldown:
		print("spawn npc")
		cooldown = true
		$cooldown_timer.start(0.6)
		
		var npc_obj := _get_some_hidden_object("npc")

		if npc_obj:
			npc_obj.global_position = $objects.global_position + Vector2(1600, 0)
		#else:
			#_spawn_new_rock()
		
		randomize()
		$Objects_Spawn_Timer.wait_time = randf_range(1.8, 2.2 )
		$Objects_Spawn_Timer.start()

func _get_random_hidden_object(Object_prefix: String) -> Node2D:
	# Получиние случайного объекта из списка спрятанных объектов
	# Путем получения randi_range значения и поиска его в списке
	
	randomize() # обновление рандомизации
	
	# получение случайного числа от 0 до последнего в списке
	var object_index := randi_range(0, len(hiden_objects) - 1)
	var current_object := hiden_objects[object_index]
	
	# пока объект не удовлетворяет условию
	while Object_prefix.to_lower() not in current_object.name.to_lower():
		# получение случайного числа от 0 до последнего в списке
		randomize()
		object_index = randi_range(0, len(hiden_objects) - 1)
		current_object = hiden_objects[object_index]
	
	# перемещение между списками объекта
	hiden_objects.erase(current_object)
	objects_on_scene.append(current_object)
	return current_object

func _get_some_hidden_object(Object_prefix: String) -> Node2D:
	var object_index := 0
	var current_object := hiden_objects[object_index]
	while Object_prefix.to_lower() not in current_object.name.to_lower():
		object_index += 1
		if object_index <= len(hiden_objects) - 1:
			current_object = hiden_objects[object_index]
		else:
			print("В списке не найден искомый объект с префиксом: \"" + Object_prefix + "\"")
			return null
	hiden_objects.erase(current_object)
	objects_on_scene.append(current_object)
	return current_object

func _process(delta: float) -> void:
	if not GlobalScript.stop_game:
		for current_object in objects_on_scene:
			if current_object.global_position.x > -900:
				current_object.global_position.x -= (move_speed + $"..".speed_addition) * delta
			else:
				earse_objects_list.append(current_object)
		_clear_object_list()

func _spawn_random_object() -> void:
	if !cooldown:
		randomize()
		
		var random_chance: int = randf_range(0, 217)
		if random_chance >= 0 and random_chance <= 175:
			_spawn_new_rock()
		elif random_chance >= 176 and random_chance <= 184:
			_spawn_new_log()
		elif random_chance >= 185 and random_chance <= 200:
			_spawn_new_stump()
		elif random_chance >= 201 and random_chance <= 202:
			_spawn_new_shifrator()
		elif random_chance >= 203 and random_chance <= 215:
			_spawn_new_npc()
		elif random_chance >= 216 and random_chance <= 217:
			_spawn_coin_group()
	else:
		$Objects_Spawn_Timer.wait_time = 0.7
		$Objects_Spawn_Timer.start()

func _on_objects_spawn_timer_timeout() -> void:
	if not GlobalScript.stop_game:
		_spawn_random_object()

func _on_cooldown_timer_timeout() -> void:
	cooldown = false
