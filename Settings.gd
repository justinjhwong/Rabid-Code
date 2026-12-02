extends Control








func _ready():
	$ConfirmationDialog.get_cancel().connect("pressed", self, "cancelled")
	pass




func _on_OptionButton_item_selected(index):
	if index == 1:
		if Input.get_connected_joypads().size() == 0:
			$ConfirmationDialog.popup()
		else:
			Game.controller_mode = true
			$Button.visible = false
			$Label2.visible = true
	else:
		Game.controller_mode = false
		$Button.visible = true
		$Label2.visible = false
	pass


func _on_ConfirmationDialog_confirmed():
	Game.controller_mode = true
	$Button.visible = false
	$Label2.visible = true
	pass

func cancelled():
	$OptionButton.selected = 0


func _on_Button_pressed():
	get_tree().change_scene("res://Title Screen.tscn")
	pass
