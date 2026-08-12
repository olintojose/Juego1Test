extends Area2D

## Meta de fin de nivel: al tocarla el mago, muestra el cartel y pausa el juego.

@onready var fondo: ColorRect = $Cartel/Fondo

var _completado := false


func _on_body_entered(body: Node2D) -> void:
	if _completado or not body.is_in_group("jugador"):
		return
	_completado = true
	fondo.visible = true
	get_tree().paused = true
