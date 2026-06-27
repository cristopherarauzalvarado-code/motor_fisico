extends Node2D

# Variables
const RIGHT = Vector2.RIGHT
export var velocidad: int = 30  # Velocidad de la bala
export var dano: int = 1        # Daño que inflige la bala

# Límites del mapa
export var limites = Rect2(Vector2(0, 0), Vector2(1024, 768))  # Cambia según las dimensiones reales

func _ready():
	print("Bala lista para detectar colisiones.")
	# Eliminar esta línea ya que la señal ya está conectada automáticamente
	# $Area2D.connect("area_entered", self, "_on_Area2D_area_entered")

func _physics_process(delta):
	# Movimiento de la bala
	var move = RIGHT.rotated(rotation) * velocidad
	global_position += move

	# Verificar si la bala salió de los límites del mapa por los lados o la parte inferior
	if global_position.x < limites.position.x or global_position.x > limites.position.x + limites.size.x or global_position.y > limites.position.y + limites.size.y:
		print("Bala salió de los límites del mapa, eliminando...")
		queue_free()

func _on_Area2D_area_entered(area):
	print("Colisión detectada con ", area.name)
	var enemigos = get_tree().get_nodes_in_group("enemigos")
	#if area.is_in_group("enemigos"):
	print("Colisión detectada con enemigo: ", area.name)
	if area.get_parent().has_method("recibir_dano"):
		area.get_parent().recibir_dano(dano)
		print("Bala eliminada tras colisión.")
		queue_free()  # Elimina la bala tras el impacto
