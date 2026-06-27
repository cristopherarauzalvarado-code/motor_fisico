extends PathFollow2D

# Variables
export var salud_inicial = 5  # Salud inicial del enemigo
export var speed = 100       # Velocidad del enemigo
var salud_actual             # Salud actual del enemigo
var vivo = true              # Estado del enemigo

# Observer: Lista de observadores
var observadores = []

func _ready():
	# Añadir al enemigo al grupo "enemigos"
	add_to_group("enemigos")
	offset = 0
	salud_actual = salud_inicial
	vivo = true
	set_process(true)
	unit_offset = 0

func _process(delta):
	if vivo:
		# Verifica si el padre es un Path2D
		var path = get_parent() as Path2D
		if path:
			unit_offset += speed * delta / path.curve.get_baked_length()
			if unit_offset >= 1.0:
				reaparecer()
		else:
			print("Error: El nodo padre no es un Path2D.")
			
# Función para registrar observadores
func registrar_observador(objeto):
	observadores.append(objeto)

# Función para notificar a los observadores
func notificar(evento):
	for obs in observadores:
		if obs.has_method(evento):
			obs.call_deferred(evento, self)

# Función para recibir daño
func recibir_dano(dano):
	if not vivo:
		return  # No recibe daño si ya está muerto

	salud_actual -= dano
	notificar("enemigo_recibio_dano")  # Notifica a los observadores
	print("Recibiendo daño: ", dano, " Salud restante: ", salud_actual)

	# Verifica si la salud llegó a 0
	if salud_actual <= 0:
		morir()

# Función para manejar la muerte del enemigo
func morir():
	if not vivo:
		return  # Evita múltiples ejecuciones si ya está muerto

	vivo = false
	notificar("enemigo_muerto")  # Notifica a los observadores
	queue_free()  # Elimina el enemigo

# Función para reaparecer al inicio del recorrido
func reaparecer():
	salud_actual = salud_inicial  # Restaura la salud
	vivo = true                   # El enemigo vuelve a estar vivo
	unit_offset = 0               # Vuelve al inicio del camino
	notificar("enemigo_reaparecio")  # Notifica que reapareció

func _on_Area2D_area_entered(area):
	pass # Replace with function body.
