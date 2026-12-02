extends CanvasLayer








func _ready():
	pass







func _on_Timer_timeout():
	$ColorRect.material.set_shader_param("SOFTNESS", $ColorRect.material.get_shader_param("SOFTNESS") - 0.005)
	pass
