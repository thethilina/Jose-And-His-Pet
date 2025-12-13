extends CharacterBody2D
@onready var ray_cast_2d: RayCast2D = $RayCast2D
@onready var area_2d: Area2D = $Area2D
const SeePlayer = preload("res://Scripts/PetBrain/AI/LEAFS/SeePlayer.gd")

@export var player: Node2D = null
var SPEED = 115
var DISTANCETOPLAYER = 0



func _physics_process(delta: float) -> void:
	if player != null:	
		ray_cast_2d.target_position = player.global_position - ray_cast_2d.global_position
		DISTANCETOPLAYER = global_position.distance_to(player.global_position)
	SeePlayer.tick()
	
	
	
	


		
		
