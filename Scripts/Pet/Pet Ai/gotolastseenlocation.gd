extends BTNode
class_name Gotolast




func tick(ai: Node, _delta: float) -> int:
	
	var detection_area = ai.get_node("Sens")
	
	if detection_area == null:
		push_error("Gotolast: Detection area not found! Check the @onready path.")
		return FAILURE
	
	var crumbs = ai.get_tree().get_nodes_in_group("breadcrumb")
	if crumbs.is_empty():
		return FAILURE
	
	var best_crumb: Node2D = null
	var best_distance: float = INF
	var space_state = ai.get_world_2d().direct_space_state
	
	# Get all bodies currently overlapping the detection area
	var overlapping_bodies = detection_area.get_overlapping_bodies()
	var overlapping_areas = detection_area.get_overlapping_areas()
	
	for crumb in crumbs:
		if not is_instance_valid(crumb):
			continue
		
		# ONLY consider breadcrumbs INSIDE the detection area
		if not (crumb in overlapping_bodies or crumb in overlapping_areas):
			continue  # Skip if not inside sensor range
		
		var crumb_pos = crumb.global_position
		var dist = ai.global_position.distance_to(crumb_pos)
		
		# Optional: remove if too close (you can comment out if you don't want this)
		if dist < 30.0:
			crumb.queue_free()
			continue
		
		# Raycast for line of sight
		var query = PhysicsRayQueryParameters2D.create(ai.global_position, crumb_pos)
		query.exclude = [ai]
		var result = space_state.intersect_ray(query)
		
		if not result or result.collider == crumb:
			if dist < best_distance:
				best_distance = dist
				best_crumb = crumb
	
	if best_crumb == null:
		return FAILURE
	
	# Steer to the closest visible breadcrumb INSIDE the area
	var dir = ai.compute_steering(best_crumb.global_position)
	if dir.length() < 0.1:
		return RUNNING
	
	ai.velocity = dir * ai.max_speed
	ai.move_and_slide()
	
	return RUNNING
