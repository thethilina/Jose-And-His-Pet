
extends BTNode
class_name SeePlayer

@export var max_sight_distance: float = 400.0  
@export var raycast_node_path: NodePath = NodePath("RayCast2D")  

func tick(actor: Node, blackboard: Dictionary) -> State:

	if not actor.has_node(raycast_node_path):
		return State.FAILURE
	if actor.player == null:
		return State.FAILURE
	
	var ray_cast_2d: RayCast2D = actor.get_node(raycast_node_path)
	

	ray_cast_2d.target_position = actor.player.global_position - ray_cast_2d.global_position
	

	var distance = actor.global_position.distance_to(actor.player.global_position)
	if distance > max_sight_distance:
		return State.FAILURE
	
	
	ray_cast_2d.force_raycast_update()
	var hit = ray_cast_2d.get_collider()
	
	if hit == actor.player:
	
		blackboard["target"] = actor.player
		blackboard["distance_to_player"] = distance
		print("I see you master") 
		return State.SUCCESS
	
	return State.FAILURE
