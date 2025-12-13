extends BTNode
class_name Sequence

func tick(actor: Node, blackboard: Dictionary) -> State:
	for child in get_children():
		match child.tick(actor, blackboard):
			State.SUCCESS:
				continue
			State.RUNNING, State.FAILURE:
				return child.tick(actor, blackboard)  
	return State.SUCCESS
