extends CharacterBody2D

const PLAYER_SPEED = 300.0
var movement = Vector2.ZERO

func _process(delta: float):
	player_movement(delta)
	
	velocity = movement * PLAYER_SPEED
	move_and_slide()
	
func player_movement(delta: float) -> void:
	if Input.is_action_pressed("up"):
		movement = Vector2.UP
		rotation_degrees = 90
	elif Input.is_action_pressed("down"):
		movement = Vector2.DOWN
		rotation_degrees = 270
	elif Input.is_action_pressed("right"):
		movement = Vector2.RIGHT
		rotation_degrees = 180
	elif Input.is_action_pressed("left"):
		movement = Vector2.LEFT
		rotation_degrees = 0
