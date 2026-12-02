extends Area2D
class_name Bullet




var target_position: = Vector2.ZERO
const speed = 2000

func _ready() -> void :
	target_position = get_global_mouse_position()
	look_at(target_position)
	pass

func _physics_process(delta: float) -> void :

	position += transform.x * delta * speed

func _on_Bullet_body_entered(body: PhysicsBody2D) -> void :
	if not body.is_in_group("player"):
		queue_free()
	pass


func _on_VisibilityEnabler2D_screen_exited() -> void :
	queue_free()
	pass
