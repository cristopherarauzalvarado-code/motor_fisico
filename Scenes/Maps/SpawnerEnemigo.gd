extends Node2D

# Escena del enemigo a instanciar
export var enemigo_scene: PackedScene
export var tiempo_entre_enemigos: float = 2.5
export var cantidad_enemigos: int = -1  # -1 para enemigos infinitos

# Control interno
var cantidad_generada: int = 0

func _ready():
	# Conectar el temporizador si no está conectado
	if not $Timer.is_connected("timeout", self, "_generar_enemigo"):
		$Timer.connect("timeout", self, "_generar_enemigo")
	$Timer.start(tiempo_entre_enemigos)

func _generar_enemigo():
	# Controla la cantidad máxima de enemigos
	if cantidad_enemigos != -1 and cantidad_generada >= cantidad_enemigos:
		$Timer.stop()
		return
	
	# Crear un nuevo enemigo
	var enemigo = enemigo_scene.instance()
	
	# Añadir el enemigo al Path2D
	var path2d = get_parent()
	if not path2d is Path2D:
		print("Error: El nodo padre no es un Path2D.")
		return
	
	path2d.add_child(enemigo)
	enemigo.offset = 0  # Colocar en el inicio del Path2D
	
	cantidad_generada += 1
