extends Node2D

func _ready():
	
	if not Narrator.OnePlay.has("StartLvl5"):
		Narrator.SayTwo("Alright, final lvl! I Cranked the difficulty to 11\n& Completely removed the floor, so, good luck." , preload("res://Audio/22a.mp3") , "Now lemme hop into another match." , preload("res://Audio/22b.mp3") , "StartLvl5" , 3.0)
		Narrator.ChangeText("Do u wanna hear a fun fact? I leturly downloaded Clash Royale only for this joke." , 6.2 , 18.0)
