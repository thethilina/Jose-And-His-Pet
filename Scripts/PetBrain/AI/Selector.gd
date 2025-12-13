extends BTNode
class_name Selector

func tick(actor: Node, blackboard: Dictionary) -> State:
	for child in get_children():
		match child.tick(actor, blackboard):
			State.FAILURE:
				continue
			State.RUNNING, State.SUCCESS:
				return child.tick(actor, blackboard) 
	return State.FAILURE
