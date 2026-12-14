extends CharacterBody2D

const MOVEMENT_SPEED: float = 400.0
const ARENA_HEIGHT: float = 540.0

@onready var paddle_height: float = $CollisionShape2D.shape.size.y

func _physics_process(_delta: float) -> void:
	var direction: float = Input.get_axis("movement_up","movement_down")
	velocity = Vector2(0.0, direction * MOVEMENT_SPEED)
	move_and_slide()
	
	position.y = clampf(position.y, paddle_height / 2.0, ARENA_HEIGHT - paddle_height / 2.0)
