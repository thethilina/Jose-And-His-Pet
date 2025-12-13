extends BTNode
class_name RootNode

var blackboard: Dictionary = {}

func _process(delta: float) -> void:
	blackboard["delta"] = delta
	var child = get_child(0)
	if child:
		var state = child.tick(get_parent(), blackboard)
