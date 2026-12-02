extends Navigation2D





var target = null
onready var character = $Racoon
var path = []
var walk_distance = 0
var cooldown = false
var speed = 300

func _ready():
	speed = 300
	randomize()
	$Racoon.position = Vector2(randi() % 8000 - 4000, randi() % 6000 - 3000)



	pass





func _physics_process(delta):
	speed = 300 + (60 - Game.time) * 5
	if not target == null and not cooldown:
		character.look_at(target.global_position)
		walk_distance = speed * delta
		move_along_path(walk_distance)
		_update_navigation_path(character.get_global_position(), target.global_position)
	if target == self and target.global_position.distance_to(global_position) < 10:
		queue_free()
func move_along_path(distance):
	var last_point = character.global_position
	while path.size():
		var distance_between_points = last_point.distance_to(path[0])
		
		if distance <= distance_between_points:
			character.position = last_point.linear_interpolate(path[0], distance / distance_between_points)
			return
		
		distance -= distance_between_points
		last_point = path[0]
		path.remove(0)
	
	character.position = last_point
	set_process(false)


func _update_navigation_path(start_position, end_position):
	
	
	
	path = get_simple_path(start_position, end_position, true)
	
	
	path.remove(0)
	set_process(true)


func _on_AreaDetector_body_entered(body: Node) -> void :
	if body as Player != null:
		target = body
		









func _on_HitBox_body_entered(body: Node) -> void :
	if body as Player != null:
		$Racoon.modulate.a = 0
		yield(get_tree().create_timer(0.5), "timeout")
		Game.emit_signal("player_hurt")
		target = self
		queue_free()
	pass


func _on_HitBox_area_entered(area) -> void :
	if area.is_in_group("bullet"):
		set_physics_process(false)
		speed = 0
		Game.shots_landed += 1
		yield(get_tree().create_timer(2), "timeout")
		set_physics_process(true)
		speed = 300
	pass
