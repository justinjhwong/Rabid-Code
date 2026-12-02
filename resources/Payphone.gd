extends StaticBody2D
signal set_inspect_text(message)
signal set_talk_text(message)
var detect_range: = false
func _input(event: InputEvent):
	if Input.is_action_just_pressed("shoot") and detect_range and not Game.bitten:
		get_tree().paused = true
		emit_signal("set_talk_text", "[center]You will need 5 coins to use the payphone[/center]")
		get_tree().paused = false
	elif Input.is_action_just_pressed("shoot") and detect_range and Game.bitten:
		if Game.coins > 4:
			Game.coins = Game.coins - 5
			get_tree().change_scene("res://Win.tscn")
		else:
			emit_signal("set_talk_text", "[center]You need more coins![/center]")
func _on_DetectRange_body_entered(body: Node):
	if body as Player != null:
		emit_signal("set_inspect_text", "Press Shoot to Inspect")
		detect_range = true

func _on_DetectRange_body_exited(body: Node):
	if body as Player != null:
		emit_signal("set_inspect_text", "")
		detect_range = false
	pass


func _on_LineEdit_text_entered(new_text):
	if new_text as int == Game.code:
		get_tree().paused = true
		emit_signal("set_talk_text", "[center] The ambulance has been called. [/center]")
		get_tree().change_scene("res://Win.tscn")
	else:
		get_tree().paused = true
		emit_signal("set_talk_text", "[center] Hi, you must have the wrong number. [/center]")
		get_tree().paused = false
	pass
