extends CanvasLayer



var TextTween: Tween
var OnePlay = []
var SayCount = 0

func say(text: String , voice: AudioStream = null , dur: float = 3.5):
	
	SayCount += 1
	
	$Voice.stop()
	$Box.visible = true
	$Box/Label.text = text
	$Box/Label.visible_ratio = 0.0
	
	if TextTween != null:
		TextTween.kill()
	
	if voice != null:
		$Voice.stream = voice
		$Voice.play()
		dur = voice.get_length() + 0.7
	
	TextTween = create_tween()
	
	TextTween.tween_property($Box/Label , "visible_ratio" , 1.0 , 3.6)
	TextTween.tween_interval(dur)
	TextTween.tween_callback(UnBox)
	


func UnBox():
	$Box.visible = false

func OneSay(id: String , text: String , voice: AudioStream = null , dur: float = 3.5):
	if not OnePlay.has(id):
		
		OnePlay.append(id)
		say(text , voice , dur)
	

func VisHint():
	$ReHint.visible = true
	

func UnvisHint():
	$ReHint.visible = false

func StartLvl(text: String , voice: AudioStream = null , dur: float = 3.5):
	
	var CurrentCount = SayCount
	
	await  get_tree().create_timer(1.0).timeout
	
	if SayCount == CurrentCount:
		say(text , voice , dur)
	



func SayTwo(text1: String , voice1: AudioStream , text2: String , voice2: AudioStream):
	
	say(text1 , voice1)
	
	var CurrentCount = SayCount
	
	if voice1 != null:
		await $Voice.finished 
	else:
		await  TextTween.finished
	
	if SayCount == CurrentCount:
		say(text2 , voice2)

func SayThree(text1: String , voice1: AudioStream , text2: String , voice2: AudioStream , text3: String , voice3: AudioStream):
	
	say(text1 , voice1)
	
	var CurrentCount = SayCount
	
	if voice1 != null:
		await $Voice.finished 
	else:
		await TextTween.finished
	
	if SayCount == CurrentCount:
		say(text2 , voice2)
	
	
	CurrentCount = SayCount
	
	if voice1 != null:
		await $Voice.finished 
	else:
		await TextTween.finished
	
	if SayCount == CurrentCount:
		say(text3 , voice3)
	
	
