extends Area2D  # El enemigo está basado en un nodo Area2D

export var velocidad: float = 100  # Velocidad del enemigo
onready var path_follow = get_parent()  # Acceder al nodo padre (PathFollow2D)

func _process(delta):
	if path_follow and path_follow is PathFollow2D:
		# Mover al enemigo siguiendo el PathFollow2D
		path_follow.offset += velocidad * delta
		
		# Alinear la posición global del Area2D con el PathFollow2D
		global_position = path_follow.global_position
		rotation = path_follow.rotation  # Rotar el enemigo si es necesario
	else:
		print("Error: El nodo padre no es PathFollow2D.")

func _on_Area2D_body_entered(body):
	if body.is_in_group("torretas"):
		queue_free()  # Elimina al enemigo si choca con una torreta
