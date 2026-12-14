extends Area2D

@export_file("*.tscn") var NxtLvl: String

@export var end = false

func _on_body_entered(body: Node2D) -> void:
	
	if body.is_in_group("Ball"):
		
		if NxtLvl == "":
			get_tree().reload_current_scene.call_deferred()
		else:
			Narrator.UnvisHint()
			if end == true:
				Narrator.say("Let's Goo, We beat the game!\nWait.. did I say 'we'? I meant 'I' beat the game! WOHOOOOO..." , preload("res://Audio/23.mp3"))
				Narrator.OnePlay.clear()
				Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			get_tree().change_scene_to_file.call_deferred(NxtLvl)
