extends CharacterBody2D

const SPRITE_SPEED: float = 1
@onready var player_skin = SaveConfigurations._get_value("skin")
@export var JUMP_VELOCITY := -1200
@export var SPEED: int = 350
var speed_addition: int = 0
var sprite_speed_addition: float = 0
var died: = false
var skin_array: Array = ["red", "green", "yellow"]


func _ready() -> void:
	if player_skin in skin_array:
		skin_array.erase(player_skin)
	
	randomize()
	$Sprite.sprite_frames = load("res://npc skins/" + skin_array[randi_range(0, len(skin_array) - 1)] + ".tres")
	
	$Sprite.play("run")

func _process(delta: float) -> void:
	$Shadow.position.x = position.y
	$Shadow.position.y = - position.y

func _physics_process(delta: float) -> void:
	if !GlobalScript.stop_game:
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
			
			speed_addition = $"../../..".speed_addition / 2
			sprite_speed_addition = $"../../..".speed_addition / 1000
			$Sprite.speed_scale = SPRITE_SPEED + sprite_speed_addition
			global_position.x -= (SPEED + speed_addition) * delta
		else:
			randomize()
			$Sprite.sprite_frames = load("res://npc skins/" + skin_array[randi_range(0, len(skin_array) - 1)] + ".tres")
		move_and_slide()
		
	else:
		if GlobalScript.player_dead:
			if $Sprite.animation != "damage":
				$Sprite.play("damage")
		else:
			if $Sprite.is_playing():
				$Sprite.speed_scale = 0
