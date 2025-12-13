extends CharacterBody2D
@onready var ray_cast_2d: RayCast2D = $RayCast2D
@onready var area_2d: Area2D = $Area2D

var player: Node2D = null
var seeplayer = false
var SPEED = 115
var DISTANCETOPLAYER = 0



func _physics_process(delta: float) -> void:
	if player != null:	
		ray_cast_2d.target_position = player.global_position - ray_cast_2d.global_position
		DISTANCETOPLAYER = global_position.distance_to(player.global_position)
	
	seeplayer = isSeeingplayer()
	
	
	


		
		
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player = body
		print("Player entered:", player)


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body == player:
		print("Player exited")
		player = null

func isSeeingplayer() -> bool:
	if player == null:
		return false

	
	ray_cast_2d.force_raycast_update()

	var hit = ray_cast_2d.get_collider()

	
	if hit == player:
		print("I see you master")
		return true
	else:
		return false
		
