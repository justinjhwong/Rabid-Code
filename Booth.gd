extends StaticBody2D
signal set_inspect_text(message)
signal set_talk_text(message)
var detect_range: = false
func _input(event: InputEvent):
	if Input.is_action_just_pressed("shoot") and detect_range:
		emit_signal("set_talk_text", "[center]Sorry, the hospital is not open to visitors. If you have an emergency, please use the payphones to dial the emergency number.[/center]")
func _on_DetectRange_body_entered(body: Node):
	if body as Player != null:
		emit_signal("set_inspect_text", "Press Shoot to Enter")
		detect_range = true

func _on_DetectRange_body_exited(body: Node):
	if body as Player != null:
		emit_signal("set_inspect_text", "")
		detect_range = false
	pass
