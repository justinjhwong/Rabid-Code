extends Label






var score: = 0

func _ready():
	for i in range(60 - Game.time):
		score = score + 10
		text = "Your Score: " + score as String
		yield(get_tree().create_timer(0.02), "timeout")
	for i in range(Game.shots_landed):
		score = score + 20
		text = "Your Score: " + score as String
		yield(get_tree().create_timer(0.02), "timeout")
	for i in range(Game.coins):
		score = score + 30
		text = "Your Score: " + score as String
		yield(get_tree().create_timer(0.02), "timeout")
	pass







func _on_Button_pressed():
	get_tree().change_scene("res://Title Screen.tscn")
	pass
