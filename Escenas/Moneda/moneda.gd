extends Area2D

## Se emite cuando el jugador recoge la moneda (útil para el marcador/HUD).
signal recogida_por_jugador

@onready var sprite: Sprite2D = $Sprite2D
@onready var colision: CollisionShape2D = $CollisionShape2D
@onready var sonido: AudioStreamPlayer = $Sonido

var _recogida := false


func _on_body_entered(body: Node2D) -> void:
	# Solo reacciona una vez y solo ante el jugador.
	if _recogida or not body.is_in_group("jugador"):
		return
	_recogida = true

	Juego.sumar_moneda()
	recogida_por_jugador.emit()

	# Ocultamos la moneda y desactivamos su colisión, pero mantenemos el nodo
	# vivo hasta que termine el sonido para que no se corte.
	sprite.visible = false
	colision.set_deferred("disabled", true)
	sonido.play()
	await sonido.finished
	queue_free()
