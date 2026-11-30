extends CharacterBody2D

const PLAYER_SPEED = 300.0

func _process(delta: float):
	pass
	
	
func player_movement(delta: float) -> void:
	if Input.is_action_pressed("up"):
		position.y -= PLAYER_SPEED * delta
	elif Input.is_action_pressed("down"):
		position.y += PLAYER_SPEED * delta
	elif Input.is_action_pressed("right"):
		position.x += PLAYER_SPEED * delta
	elif Input.is_action_pressed("left"):
		position.x += PLAYER_SPEED * delta
