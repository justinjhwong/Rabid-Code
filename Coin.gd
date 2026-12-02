extends Area2D









func _on_Coin_body_entered(body: Node) -> void :
	if body as Player != null:
		Game.set_coins(Game.coins + 1)
		queue_free()
	pass
