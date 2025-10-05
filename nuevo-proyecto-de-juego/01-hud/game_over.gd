extends Node2D
const SCENE_reinicio= "res://start.tscn" 

func _on_timer_timeout() -> void:
	var _error = get_tree().change_scene_to_file(SCENE_reinicio)
	
	pass # Replace with function body.
