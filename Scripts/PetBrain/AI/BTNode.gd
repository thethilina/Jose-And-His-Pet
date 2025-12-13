extends Node
class_name BTNode

enum State {
	SUCCESS = 0,
	FAILURE = 1,
	RUNNING = 2
}

func tick(actor: Node, blackboard: Dictionary) -> State:
	return State.FAILURE 
