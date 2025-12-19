extends Node2D


@export var lifetime := 2.0

func _ready():
	await get_tree().create_timer(lifetime).timeout
	queue_free()
