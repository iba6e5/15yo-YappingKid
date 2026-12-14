extends Node2D

func _ready():
	Narrator.StartLvl("How clean is the difficulty curve? \nPretty fire right?" , preload("res://Audio/15.mp3"))


func _on_lever_activated() -> void:
	Narrator.OneSay("Lvl4Lever" , "Wow opened it for urself, locked it on urself, lol" , preload("res://Audio/16.mp3"))


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Ball"):
		Narrator.say("I know the gap's tiny, but trust me u got this." , preload("res://Audio/17.mp3"))
		$Area2D.queue_free()



func _on_area_2d_2_body_entered(body: Node2D) -> void:
	if body.is_in_group("Ball"):
		Narrator.say("See? told u." , preload("res://Audio/18.mp3"))
		$Area2D2.queue_free()



func _on_diamond_taken() -> void:
	Narrator.say("Try to keep it u'll need it for the end \nOh yeah yeah... those walls flip on every shot btw" , preload("res://Audio/19.mp3"))


func _on_ball_wasted_11() -> void:
	Narrator.say("Wasted the shot? restart time (:" , preload("res://Audio/20.mp3"))
	Narrator.VisHint()

func _on_lever_2_activated() -> void:
	Narrator.say("tbh, watching u play is lowkey a vibe..." , preload("res://Audio/21.mp3") , 3.4)
