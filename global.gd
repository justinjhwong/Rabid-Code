extends Node





signal coins_changed
signal player_hurt
var code: = randi() % 999
var coins: = 0 setget set_coins
var time: = 90
var shots_landed: = 0
var bitten: = false
var controller_mode: = false
func _ready() -> void :
	randomize()
	code = randi() % 999
	Game.connect("player_hurt", self, "player_hurt")
	print(Input.get_connected_joypads())

func set_coins(value: int) -> void :
	coins = value
	emit_signal("coins_changed")



func player_hurt() -> void :
	bitten = true
	pass

func _on_joy_connection_changed(device_id, connected):
	if connected:
		print(Input.get_joy_name(device_id))
	else:
		print("Keyboard")
