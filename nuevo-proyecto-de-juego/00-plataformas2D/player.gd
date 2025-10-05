extends CharacterBody2D
# Script para el nodo Player (CharacterBody2D)
const GAME_OVER_SCENE = preload("res://01-hud/game_over.tscn")


# Ajusta estos valores a tu gusto, pero que sean pequeños para una sensación rápida
const SPEED = 100.0
const JUMP_VELOCITY = -400.0 # Valor negativo para ir hacia arriba
const GRAVITY = 800.0

var direction = 0 # -1 para izquierda, 1 para derecha

func _jump():
	velocity.y = JUMP_VELOCITY

func _physics_process(delta):
	# 1. Aplicar Gravedad
	velocity.y += GRAVITY * delta
	
	# 2. Entrada de Movimiento Horizontal
	#direction = Input.get_axis("ui_left", "ui_right")
	direction = 1
	velocity.x = direction * SPEED
	# 3. Entrada de Salto
	if is_on_floor():
		#print("piso")
		if Input.is_action_just_pressed("ui_accept"): # El espacio por defecto
			_jump()
	# Mover y Colisionar
	move_and_slide()
	# muerte por fondo
	#print(position.y)
	if position.y > 500:
		print ("Muerte caiste en la lava")
		_gameOver()
		#var error = get_tree().change_scene_to_file(SCENE_GO)
		#if error != OK:
			#print("Error al cambiar de escena: ", error)
				
func _on_texture_button_pressed() -> void:
	if is_on_floor():
		#print("piso")
		_jump()
	pass # Replace with function body.
	
func _gameOver():
	print("carga escena gameOver")
	#var error = get_tree().change_scene_to_file(GAME_OVER_SCENE)
	#if error != OK:
		#print("Error al cambiar de escena: ", error)
	var game_over_screen = GAME_OVER_SCENE.instantiate()
	add_child(game_over_screen)
