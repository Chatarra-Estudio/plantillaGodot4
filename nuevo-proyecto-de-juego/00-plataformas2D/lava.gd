extends Node2D
# La puta IA no va:
#
#func _on_Lava_body_entered(body):
	## Asume que tu Player se llama "Player" en el editor o tiene un grupo "player"
	#if body.name == "Player":
		#print("¡Tocado por la lava! Reiniciando...")
		## Implementación simple para reiniciar la escena:
		#get_tree().reload_current_scene()
		
		# Si quieres ir a una pantalla de Game Over:
		# get_tree().change_scene_to_file("res://GameOver.tscn")
		
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		print("¡Tocado por la lava! Reiniciando...")
		# Implementación simple para reiniciar la escena:
		#get_tree().reload_current_scene()
	pass # Replace with function body.
