extends Control




func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	$Play.pivot_offset = $Play.size / 2
	$More.pivot_offset = $More.size / 2


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file.call_deferred("res://Scene/sound_on.tscn")

func _on_more_pressed() -> void:
	$BackGround.visible = true
	$MoreMenu.visible = true
	$Close.visible = true
	$MoreTexts.visible = true
	$Iba6e5.visible = true
func _on_close_pressed() -> void:
	$BackGround.visible = false
	$MoreMenu.visible = false
	$Close.visible = false
	$MoreTexts.visible = false
	$Iba6e5.visible = false
func _on_quit_mouse_entered() -> void:
	var QuitTween: Tween
	var QuitPos = Vector2(randf_range(50,1050) , randf_range(50 , 580))
	
	QuitTween = create_tween()
	QuitTween.tween_property($Quit , "position" , QuitPos , 0.2).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
	


func _on_more_mouse_entered() -> void:
	create_tween().tween_property($More , "scale" , Vector2(1.15,1.15) , 0.2)


func _on_more_mouse_exited() -> void:
	create_tween().tween_property($More , "scale" , Vector2(1.0,1.0) , 0.14)


func _on_play_mouse_entered() -> void:
	create_tween().tween_property($Play , "scale" , Vector2(1.15,1.15) , 0.14)


func _on_play_mouse_exited() -> void:
	create_tween().tween_property($Play , "scale" , Vector2(1.0,1.0) , 0.14)
