extends BTNode
class_name Repeater

@export var times: int = 1

func tick(actor: Node, blackboard: Dictionary) -> State:
	if get_child_count() != 1: return State.FAILURE
	for i in times:
		var state = get_child(0).tick(actor, blackboard)
		if state != State.SUCCESS:
			return state
	return State.SUCCESS
