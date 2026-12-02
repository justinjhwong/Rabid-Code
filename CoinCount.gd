extends TextureRect








func _ready():
	Game.connect("coins_changed", self, "update_coins")
	pass

func update_coins():
	$Label.text = str(Game.coins)



