extends ColorRect
signal finishedline








func _process(delta: float) -> void :
	if $RichTextLabel.visible_characters == 1:
		visible = true
		while $RichTextLabel.text.length() > $RichTextLabel.visible_characters:
			$RichTextLabel.visible_characters = $RichTextLabel.visible_characters + 1
			yield(get_tree().create_timer(delta), "timeout")
			if Input.is_action_pressed("flashlight"):
				$RichTextLabel.visible_characters = $RichTextLabel.text.length()
		while Input.is_action_pressed("shoot") == false:
			yield(get_tree().create_timer(delta), "timeout")
		if Input.is_action_pressed("shoot"):
				$RichTextLabel.text = ""
				visible = false
				emit_signal("finishedline", 0)




func _set_talk_text(message: String):
	visible = true
	$RichTextLabel.visible_characters = 1
	$RichTextLabel.parse_bbcode(message)
	pass




