extends BTNode
class_name UntilSuccess

var child: BTNode = null

func tick(ai: Node, delta: float) -> int:
	if child == null:
		return FAILURE
	
	var result = child.tick(ai, delta)
	if result == SUCCESS:
		return SUCCESS
	else:
		return RUNNING
