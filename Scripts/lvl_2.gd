extends Node2D


func _on_vis_toggel_body_entered(body: Node2D) -> void:
	
	if body.is_in_group("Ball"):
		create_tween().tween_property($UnvisibleThings, "position", Vector2.ZERO, 1.5).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
		$VisToggel.queue_free()
		
		Narrator.OneSay("lvl2Troll", "Bruh, thought it'd be that easy? Grab that gem, charge to 11 & SMASH that cracked wall" , preload("res://Audio/5.mp3"))


func _ready():
	Narrator.StartLvl("Okay nice, now Lvl2" , preload("res://Audio/4.mp3") , 0.0 , 0.0 , "StartLvl2")



func _on_diamond_taken() -> void:
	Narrator.say("Oh, power 11 now. if u dragged too much it's gone." , preload("res://Audio/6.mp3"))


func _on_ball_wasted_11() -> void:
	Narrator.say("I literally told u not to waste it! Go restart" , preload("res://Audio/7.mp3"))
	await Narrator.get_node("Voice").finished
	Narrator.VisHint()
	await get_tree().create_timer(3.0).timeout
	Narrator.say("Bro, just press [R] to restart." , preload("res://Audio/8.mp3"))
