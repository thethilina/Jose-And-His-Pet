extends CharacterBody2D

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
const SPEED = 120.0

func _physics_process(delta: float):
	var direction = Vector2.ZERO

	if Input.is_action_pressed("goright"):
		direction.x += 1
	if Input.is_action_pressed("goleft"):
		direction.x -= 1
	if Input.is_action_pressed("goup"):
		direction.y -= 1
	if Input.is_action_pressed("godown"):
		direction.y += 1
	if Input.is_action_just_pressed("click"):
		direction = ( get_global_mouse_position() - global_position  ).normalized()	
	
	

	if direction != Vector2.ZERO:
		direction = direction.normalized()
		velocity = direction * SPEED

		# Choose animation based on direction
		if abs(direction.x) > abs(direction.y):
			# Horizontal movement
			animated_sprite.play("walkside")
			animated_sprite.flip_h = direction.x < 0
		elif direction.y < 0:
			# Moving up
			animated_sprite.play("walkback")
			animated_sprite.flip_h = false
		else:
			# Moving down
			animated_sprite.play("walkforth")
			animated_sprite.flip_h = false
	else:
		velocity = Vector2.ZERO
		animated_sprite.play("Idle")

	move_and_slide()
