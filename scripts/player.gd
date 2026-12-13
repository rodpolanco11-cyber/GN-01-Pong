extends CharacterBody2D

const MOVEMENT_SPEED: float = 400.0

func _physics_process(_delta: float) -> void:
	var direction: float = Input.get_axis("movement_up","movement_down")
	velocity = Vector2(0.0, direction * MOVEMENT_SPEED)
	move_and_slide()
