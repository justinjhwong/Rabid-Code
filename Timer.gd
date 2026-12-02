extends Label





var time: = 60
var time_after_bite: = 15

func _ready():
	Game.connect("player_hurt", self, "player_hurt")
	pass







func _on_Timer_timeout() -> void :
	if not Game.bitten:
		time -= 1
		Game.time = time
		text = "Time Left: " + str(time)
		if time < 1:
			get_tree().change_scene("res://Win.tscn")
	else:
		add_color_override("font_color", Color(1, 0, 0))
		time_after_bite -= 1
		text = "Time Left: " + str(time_after_bite)
		if time_after_bite < 1:
			get_tree().change_scene("res://Lose.tscn")
func player_hurt() -> void :
	Game.time = time
	
