extends Node2D

#I'm tired

var ShootTheShot = false

func _on_ball_shot() -> void:
	
	ShootTheShot = true

func _ready() -> void:
	await Narrator.SayTwo("Unfortunately (for u not me),  \nthe dev of this game is a kid." , preload("res://Audio/1a.mp3") , "and kids LOVE yapping, \nso ur gonna hear me a lot" , preload("res://Audio/1b.mp3"))
	
	await Narrator.get_node("Voice").finished
	await get_tree().create_timer(5.0).timeout
	if ShootTheShot == false:
		Narrator.say("u don't know how to play?! bro, just drag & shoot" , preload("res://Audio/2.mp3") )


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Ball"):
		Narrator.say("Good Boy, now you can double jump" , preload("res://Audio/3.mp3"))
		$Area2D.queue_free()
