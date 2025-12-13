extends BTNode
class_name Inverter

var child: BTNode = null

func tick(ai: Node, delta: float) -> int:
	if child == null:
		return FAILURE  
	
	var result = child.tick(ai, delta)
	if result == SUCCESS:
		return FAILURE
	elif result == FAILURE:
		return SUCCESS
	else:
		return RUNNING
