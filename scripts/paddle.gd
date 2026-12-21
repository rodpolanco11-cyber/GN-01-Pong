extends CharacterBody2D

@export var movement_speed: float = 400.0
@export var character_movement_up: String = "movement_up"
@export var character_movement_down: String = "movement_down"

const ARENA_HEIGHT: float = 540.0

@onready var paddle_height: float = $CollisionShape2D.shape.size.y

func _physics_process(_delta: float) -> void:
	var direction: float = Input.get_axis(character_movement_up,character_movement_down)
	velocity = Vector2(0.0, direction * movement_speed)
	move_and_slide()
	
	position.y = clampf(position.y, paddle_height / 2.0, ARENA_HEIGHT - paddle_height / 2.0)
