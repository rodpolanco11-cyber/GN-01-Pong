extends CharacterBody2D


@export var movement_speed: float = 300.0

func _ready() -> void:
	velocity = Vector2(1.0, 0.0) * movement_speed
	
	
func _physics_process(delta: float) -> void:
	move_and_collide(velocity * delta)
