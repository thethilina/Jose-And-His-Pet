extends BTNode
class_name Inverter

func tick(actor: Node, blackboard: Dictionary) -> State:
	if get_child_count() != 1:
		return State.FAILURE  
	
	var child_state = get_child(0).tick(actor, blackboard)
	
	match child_state:
		State.SUCCESS:
			return State.FAILURE
		State.FAILURE:
			return State.SUCCESS
		State.RUNNING:
			return State.RUNNING
	
	return State.FAILURE
