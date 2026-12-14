extends Area2D

signal Taken



func _on_body_entered(body: Node2D) -> void:
	
	if body.is_in_group("Ball"):
		
		body.PowerActive()
		Taken.emit()
		queue_free()
		
		if body.LeftShots < 2:
			body.LeftShots = 2
		
		
		pass
