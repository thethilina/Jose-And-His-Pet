extends BTNode
class_name Repeater

var child: BTNode = null
var repeat_count: int = 0  
var current_count: int = 0

func tick(ai: Node, delta: float) -> int:
	if child == null:
		return FAILURE
	
	var result = child.tick(ai, delta)
	

	if repeat_count == 0:
		return RUNNING
	
	current_count += 1
	
	if current_count < repeat_count:
		return RUNNING
	else:
		current_count = 0
		return SUCCESS
