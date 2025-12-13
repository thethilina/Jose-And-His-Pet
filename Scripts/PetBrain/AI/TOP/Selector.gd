extends BTNode
class_name Selector

var children: Array[BTNode] = []

func tick(ai: Node, delta: float) -> int:
	for c in children:
		var result = c.tick(ai, delta)
		if result == SUCCESS:
			return SUCCESS
	return FAILURE
