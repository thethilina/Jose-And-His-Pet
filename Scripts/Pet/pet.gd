extends CharacterBody2D

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

@export var max_speed: float = 60
@export var num_rays: int = 32 : set = _set_num_rays
@export var ray_range: float = 150.0
@export var patrol_points: Array[Vector2] = []
var breadcrumbs: Array[Vector2] = []
var isseeplayer = false
@onready var eyes: RayCast2D = $Eyes
var player: CharacterBody2D = null
var current_patrol_index: int = 0
var lastseenlocation = Vector2.ZERO

var ray_directions: Array[Vector2] = []
var interest: Array[float] = []
var danger: Array[float] = []
var chase_node = Walk.new()
var gotolast = Gotolast.new()
var bt_root: Selector


func _ready():
	_generate_rays()
	setup_bt()

func setup_bt():
	var is_see_player = IsSeePlayer.new()
	var chase_node = Walk.new()
	var chase_seq = Sequence.new()
	chase_seq.children = [is_see_player, chase_node ]

	var search_seq = Sequence.new()
	search_seq.children = [gotolast]  # Just the action — fails if no crumbs

	var patrol_node = Patrol.new()

	bt_root = Selector.new()
	bt_root.children = [chase_seq,  search_seq, patrol_node]


func _physics_process(delta):
	if player != null:
		eyes.target_position = to_local(player.global_position)
		eyes.force_raycast_update()
	
	bt_root.tick(self, delta)
	
	# ----- ANIMATION LOGIC -----
	if velocity.length() > 5.0:  # Moving fast enough
		animated_sprite.play("walk")
		
		# Flip sprite based on movement direction
		if velocity.x != 0:
			animated_sprite.flip_h = velocity.x < 0
	else:
		# Stopped or very slow → play idle (or stop walk animation)
		if animated_sprite.animation != "idle":
			animated_sprite.play("idle")  # If you have an "idle" animation
		# OR if you only have "walk", just stop it:
		# animated_sprite.stop()

	move_and_slide()
	
	
func _on_sens_body_entered(body: Node2D):
	
	if body.is_in_group("player"):
		player = body


func _on_sens_body_exited(body: Node2D):
	if body.is_in_group("player"):
		
		player = null


func _set_num_rays(value: int):
	num_rays = max(1, value)
	_generate_rays()

func _generate_rays():
	ray_directions.clear()
	interest.clear()
	danger.clear()
	for i in range(num_rays):
		var angle = i * TAU / num_rays
		ray_directions.append(Vector2.RIGHT.rotated(angle))
		interest.append(0.0)
		danger.append(0.0)

func compute_steering(target_pos: Vector2, target_group: String = "") -> Vector2:
	
	for i in range(num_rays):
		interest[i] = 0.0
		danger[i] = 0.0
	
	var dir_to_target = (target_pos - global_position).normalized()
	var space_state = get_world_2d().direct_space_state
	
	for i in range(num_rays):
		var dir = ray_directions[i]
		var from = global_position
		var to = from + dir * ray_range
		var query = PhysicsRayQueryParameters2D.create(from, to)
		query.exclude = [self]
		var result = space_state.intersect_ray(query)
		
		# Always apply seek bias toward target
		interest[i] = max(0.0, dir.dot(dir_to_target))
		
		if result:
			var collider = result.collider
			if target_group != "" and collider.is_in_group(target_group):
				# Direct LOS to target: max interest, no danger
				interest[i] = 1.0
			else:
				# Obstacle
				danger[i] = 1.0
	

	var chosen_dir = Vector2.ZERO
	for i in range(num_rays):
		var weight = interest[i] * (1.0 - danger[i])
		chosen_dir += ray_directions[i] * weight
	
	if chosen_dir.length() > 0.001:
		return chosen_dir.normalized()
	return Vector2.ZERO
