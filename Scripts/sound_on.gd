extends Control


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	$Play.pivot_offset = $Play.size / 2

func _on_play_mouse_entered() -> void:
	create_tween().tween_property($Play , "scale" , Vector2(1.15,1.15) , 0.14)


func _on_play_mouse_exited() -> void:
	create_tween().tween_property($Play , "scale" , Vector2(1.0,1.0) , 0.14)


func _on_play_pressed() -> void:
	get_tree().change_scene_to_file.call_deferred("res://Scene/lvl_1.tscn")
