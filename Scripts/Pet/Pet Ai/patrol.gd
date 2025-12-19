extends BTNode
class_name  Patrol 

func tick(ai: Node, _delta: float) -> int:
		print("huttossssssssssd")
		if ai.patrol_points.is_empty():
			return FAILURE
		var target = ai.patrol_points[ai.current_patrol_index]
		var steer_dir = ai.compute_steering(target)
		if steer_dir.length() < 0.1:
			return FAILURE
		ai.velocity = steer_dir * ai.max_speed
		ai.move_and_slide()
		if ai.global_position.distance_to(target) < 20.0:
			ai.current_patrol_index = (ai.current_patrol_index + 1) % ai.patrol_points.size()
			return SUCCESS
		ai.move_and_slide()
		return RUNNING
