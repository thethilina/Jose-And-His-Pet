extends CharacterBody2D

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
const SPEED = 200.0
const BEGCRUMB = preload("res://Scenes/begcrumb.tscn")
var trail_timer := 0.0
var trail_interval := 0.00001   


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
	trail_timer += delta

	if direction != Vector2.ZERO and trail_timer >= trail_interval:
		trail_timer = 0.0
		drop_trail()
	
	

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

func drop_trail():
	var t = BEGCRUMB.instantiate()
	get_tree().current_scene.add_child(t) # avoids offset parent
	t.global_position = global_position
