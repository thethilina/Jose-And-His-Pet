extends BTNode
class_name IsSeePlayer


func tick(ai: Node, _delta: float) -> int:
	if not ai.player:
		return FAILURE
	var eyes: RayCast2D = ai.eyes
	if eyes.is_colliding() and eyes.get_collider() == ai.player:
		ai.isseeplayer = true
		return SUCCESS
	if eyes.is_colliding() and eyes.get_collider() != ai.player:
		ai.isseeplayer = false
		return FAILURE	
	return FAILURE
