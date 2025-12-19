extends BTNode
class_name Walk

@export var keep_distance: float = 50.0   # Desired distance to maintain from player
@export var tolerance: float = 20.0       # How much player can move before NPC reacts

func tick(ai: Node, _delta: float) -> int:
	if not ai.player:
		return FAILURE
	
	var player_pos = ai.player.global_position
	var to_player = player_pos - ai.global_position
	var current_distance = to_player.length()
	
	# Desired safe zone around player
	var min_dist = keep_distance - tolerance
	var max_dist = keep_distance + tolerance
	
	# If already in the good zone → do NOTHING, stay perfectly still
	if current_distance >= min_dist and current_distance <= max_dist:
		ai.velocity = Vector2.ZERO
		ai.move_and_slide()  # Clears any leftover momentum
		return RUNNING
	
	var target_pos: Vector2
	
	if current_distance < min_dist:
		# Too close → back away to reach keep_distance
		var away_dir = to_player.normalized()
		# Move backward just enough
		target_pos = ai.global_position - away_dir * (min_dist - current_distance + 10)
	
	else:
		# Too far → approach but stop at keep_distance
		var toward_dir = to_player.normalized()
		target_pos = player_pos - toward_dir * keep_distance
	
	# Only move if we need to adjust position
	var steer_dir = ai.compute_steering(target_pos)
	if steer_dir.length() > 0.1:
		ai.velocity = steer_dir * ai.max_speed
	else:
		ai.velocity = Vector2.ZERO
	
	ai.move_and_slide()
	
	return RUNNING
