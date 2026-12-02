extends KinematicBody2D
class_name Player
signal stopped_casting_light
export var MAX_SPEED: = 400
var input_vector: = Vector2.ZERO
const DIRECTION_RIGHT: = 1
const DIRECTION_LEFT: = - 1
var ACCEL: = 400
const FRICTION: = 400
var velocity: = Vector2.ZERO
const bullet: = preload("res://Bullet.tscn")
var reload: = false

func _ready():
	$RayCast2D.cast_to = get_global_mouse_position()
	Game.connect("player_hurt", self, "reduce_speed")
func _physics_process(_delta: float) -> void :
	input_vector.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	input_vector.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	input_vector = input_vector.normalized()
	if input_vector != Vector2.ZERO:
		velocity += input_vector * ACCEL
		velocity = velocity.clamped(MAX_SPEED)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, FRICTION)
	move_and_slide(velocity)
	look_at(get_global_mouse_position())
	var space_state = $RayCast2D.get_collider()
	if space_state as KinematicBody2D != null:
		space_state.modulate.a = 1

func _input(event: InputEvent) -> void :
	if event.is_action_pressed("shoot") and not reload:
		$Sprite.texture = load("res://gun.png")
		$Light2D.enabled = false
		var position_set: Bullet = bullet.instance() as Bullet
		position_set.global_position = global_position
		owner.add_child(position_set)
		reload = true
		($AnimationPlayer as AnimationPlayer).play("Load")
		yield(get_tree().create_timer(3), "timeout")
		reload = false
	if event.is_action_pressed("flashlight"):
		$Sprite.texture = load("res://flashlight.png")
		$Light2D.enabled = true
		for i in get_tree().get_nodes_in_group("Raycasts"):
			i.enabled = true
	if event.is_action_released("flashlight"):
		$Sprite.texture = load("res://gun.png")
		$Light2D.enabled = false
		for i in get_tree().get_nodes_in_group("Raycasts"):
			i.enabled = false
		emit_signal("stopped_casting_light")
		
func reduce_speed():
	MAX_SPEED = 100
	modulate.r = 1
	modulate.b = 0
	modulate.g = 0
