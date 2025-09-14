extends CharacterBody2D

@export var SPEED: int = 350
var died: = false
#var skin_array: Array = ["red", "green", "yellow"]
@export var JUMP_VELOCITY := -1200

func _ready() -> void:
	$Sprite.play("run")

func _process(delta: float) -> void:
	$Shadow.position.x = position.y
	$Shadow.position.y = - position.y

func _physics_process(delta: float) -> void:
	if !GlobalScript.stop_game:
		#if !$"../../../Ground".stop and global_position.x >= -500:\
		if global_position.x >= -500:
			if !is_on_floor():
				velocity += get_gravity() * delta * 4
			
			var collider = $RayCast.get_collider()
			if collider:
				if collider.name.to_lower() == "player" and is_on_floor():
					velocity.y = JUMP_VELOCITY
					$Sprite.play("jump")
					
			if is_on_floor() and velocity.y == 0:
				$Sprite.play("run")
					
			if velocity.y > 0:
				$Sprite.play("fall")
			
			global_position.x -= SPEED * delta
		
		#if $"../../../player/Player".die:
			#velocity = Vector2(0, 0)
			#if !died:
				#died = true
				#$Sprite.play("damage")
		
		move_and_slide()
	elif GlobalScript.stop_game and $Sprite.is_playing():
		$Sprite.play("damage")
		await get_tree().create_timer(0.5).timeout
		$Sprite.pause()
