extends Navigation2D





onready var enemy: KinematicBody2D = $Racoon as KinematicBody2D
var path: = []
var nearest_point: = Vector2.ZERO
onready var player: Player = null
const threshold = 10
var velocity: = Vector2.ZERO
const speed = - 200

func _ready():
	($Racoon / AnimatedSprite as AnimatedSprite).play()
	pass






func _physics_process(delta: float) -> void :
	if player != null:


		nearest_point = get_closest_point(player.global_position)
		enemy.look_at(player.global_position)
	if path.size() > 0:
		if enemy.global_position.distance_to(nearest_point) < threshold:
			path.remove(0)
		else:
			var direction = enemy.global_position.direction_to(nearest_point)
			velocity = direction * speed * delta


			enemy.move_and_slide(velocity)
		
func _on_AreaDetector_body_entered(body: Node) -> void :
	if body as Player != null:
		player = body as Player
	pass
