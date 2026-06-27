extends Node2D

var municion = preload("res://Scenes/Maps/bala1.tscn")  # Cargar la escena de la bala

var tiempo_disparo = 0.5  # Tiempo entre disparos (en segundos)
var temporizador_disparo = 0.0  # Temporizador interno para controlar los disparos

func _process(delta):
	turn()  # Girar la torreta hacia el mouse

	# Control de disparo automático
	temporizador_disparo -= delta
	if Input.is_action_pressed("fire") and temporizador_disparo <= 0:
		disparar()
		temporizador_disparo = tiempo_disparo  # Reiniciar el temporizador

func turn():
	var mouse_position = get_global_mouse_position()
	var turret = get_node("Turret")
	if turret:
		turret.look_at(mouse_position)
	else:
		print("Error: Nodo 'Turret' no encontrado.")

func disparar():
	var turret = get_node("Turret")
	if turret:
		# Instanciar la bala
		var bala = municion.instance()
		
		# Posicionar la bala en la punta de la torreta
		bala.global_position = turret.global_position
		
		# Configurar la rotación inicial de la bala (en la dirección de la torreta)
		bala.rotation = turret.rotation
		
		var nivel = get_node ("/root/Nivel1")
		nivel.add_child(bala)
		
		# Añadir la bala a la escena
		get_parent().add_child(bala)
	else:
		print("Error: Nodo 'Turret' no encontrado.")
