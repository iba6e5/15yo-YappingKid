extends CanvasLayer



var TextTween: Tween
var OnePlay = []
var SayCount = 0

func say(text: String , voice: AudioStream = null , sp: float = 0.0 , delay: float = 0.0):
	
	var dur: float
	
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
		
		if sp == 0.0:
			sp = max(0.1 , voice.get_length() - delay)
		
		dur = max(0.3 , voice.get_length() - delay - sp + 0.3)
		

	TextTween = create_tween().set_ignore_time_scale(true)
	
	if delay > 0.0:
		TextTween.tween_interval(delay)
	
	TextTween.tween_property($Box/Label , "visible_ratio" , 1.0 , sp)
	TextTween.tween_interval(dur)
	TextTween.tween_callback(UnBox)
	


func UnBox():
	$Box.visible = false

func OneSay(id: String , text: String , voice: AudioStream = null , sp: float = 0.0 , delay: float = 0.0):
	if not OnePlay.has(id):
		
		OnePlay.append(id)
		say(text , voice , sp , delay)
	

func VisHint():
	$ReHint.visible = true
	

func UnvisHint():
	$ReHint.visible = false

func StartLvl(text: String , voice: AudioStream = null , sp: float = 0.0 , delay: float = 0.0 , id: String = ""):
	
	if id != "":
		if OnePlay.has(id):
			return
		else:
			OnePlay.append(id)
	
	
	var CurrentCount = SayCount
	
	await  get_tree().create_timer(1.0).timeout
	
	if SayCount == CurrentCount:
		say(text , voice , sp , delay)
	
	else:
		return


func SayTwo(text1: String , voice1: AudioStream , text2: String , voice2: AudioStream , id: String = "" , sp2: float = 0.0):
	
	if id != "":
		if OnePlay.has(id):
			return
		else:
			OnePlay.append(id)
	
	say(text1 , voice1)
	
	var CurrentCount = SayCount
	
	if voice1 != null:
		await $Voice.finished 
	else:
		await  TextTween.finished
	
	if SayCount == CurrentCount:
		say(text2 , voice2 , sp2)

func SayThree(text1: String , voice1: AudioStream , text2: String , voice2: AudioStream , text3: String , voice3: AudioStream , delay1: float = 0.0):
	
	say(text1 , voice1 , 0.0 , delay1)
	
	var CurrentCount = SayCount
	
	if voice1 != null:
		await $Voice.finished 
	else:
		await TextTween.finished
	
	if SayCount == CurrentCount:
		say(text2 , voice2)
		
	else:
		return
	
	CurrentCount = SayCount
	
	if voice2 != null:
		await $Voice.finished 
	else:
		await TextTween.finished
	
	if SayCount == CurrentCount:
		say(text3 , voice3)
	
	

func ChangeText(text: String , sp: float = 2.0 , delay: float = 0.0):
	if delay > 0.0: 
		await get_tree().create_timer(delay).timeout
		if not $Voice.playing: 
			return
	$Box/Label.text = text
	$Box/Label.visible_ratio = 0.0
	
	if TextTween != null:
		TextTween.kill()
	
	TextTween = create_tween().set_ignore_time_scale(true)
	TextTween.tween_property($Box/Label , "visible_ratio" , 1.0 , sp)
	TextTween.tween_interval(max(0.3, $Voice.stream.get_length() - $Voice.get_playback_position() - sp + 0.3))
	TextTween.tween_callback(UnBox)
