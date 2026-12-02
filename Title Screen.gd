extends Control








func _ready():
	pass







func _on_Button_pressed():
	Game.bitten = false
	get_tree().change_scene("res://World.tscn")
	pass


func _on_Settings_pressed():
	get_tree().change_scene("res://Settings.tscn")
	pass
