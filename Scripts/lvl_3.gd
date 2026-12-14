extends Node2D


var TheDiamondFalls = false



func _on_area_2d_body_entered(body: Node2D):
	if body.is_in_group("Ball"):
		TheDiamondFalls = true
		$Area2D.queue_free()
		create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS).tween_property($Diamond, "position", Vector2(-311, 115), 0.5).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
		if not Narrator.get_node("Voice").playing:
			Narrator.say("Oops, my bad, go down" , preload("res://Audio/13.mp3"))

func _on_area_2d_2_body_entered(body: Node2D):
	if body.is_in_group("Ball") and TheDiamondFalls == true:
		create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS).tween_property($Walls/Wall2, "position", Vector2(0, -50), 0.5)
		$Area2D2.queue_free()
		if not Narrator.get_node("Voice").playing:
			Narrator.say("Now go up (:" , preload("res://Audio/14.mp3"))

func _ready():
	Narrator.StartLvl("Alright, time to crank up the game." , preload("res://Audio/9.mp3"))


func _on_area_2d_3_body_entered(body: Node2D) -> void:
	if body.is_in_group("Ball"):
		Narrator.say("Press [E] & crank this lever to 11!" , preload("res://Audio/10.mp3"))
		$Area2D3.queue_free()

func _on_area_2d_4_body_entered(body: Node2D) -> void:
	if body.is_in_group("Ball"):
		Narrator.say("Man ur gameplay is so boring, \nimma go grab some snacks" , preload("res://Audio/11.mp3") , 3.3)
		$Area2D4.queue_free()

func _on_area_2d_5_body_entered(body: Node2D) -> void:
	if body.is_in_group("Ball"):
		Narrator.SayThree("Yo, I'm back! wanna hear a fun fact?" , preload("res://Audio/12a.mp3") , "Silence means yes, so I'll take that as a yes." , preload("res://Audio/12b.mp3") , "The fact is: This is my first game that isn't vibe coded, \nso this jam forced me to lock in." , preload("res://Audio/12c.mp3") , 2.8)
		$Area2D5.queue_free()
