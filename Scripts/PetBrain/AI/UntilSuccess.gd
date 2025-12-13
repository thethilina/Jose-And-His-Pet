extends BTNode
class_name UntilSuccess

func tick(actor: Node, blackboard: Dictionary) -> State:
	if get_child_count() != 1: return State.FAILURE
	var state = get_child(0).tick(actor, blackboard)
	if state == State.SUCCESS:
		return State.SUCCESS
	return State.RUNNING  
