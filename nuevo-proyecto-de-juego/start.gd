extends Node2D
# Reemplaza "GameScene.tscn" con el nombre de tu escena de juego principal.
const NEXT_SCENE = "res://00-plataformas2D/plataformas_2d_00.tscn" 

#func _ready():
	## Conecta la señal `pressed()` del botón si no lo hiciste en el editor
	#if self is TextureButton:
		#self.connect("pressed", Callable(self, "_on_TextureButton_pressed"))
#
func _on_TextureButton_pressed():
	# Carga la nueva escena
	var error = get_tree().change_scene_to_file(NEXT_SCENE)
	if error != OK:
		print("Error al cambiar de escena: ", error)

func _on_texture_button_pressed() -> void:
	_on_TextureButton_pressed()
	print("hola")
	pass # Replace with function body.
