extends Area2D

## Zona invisible al fondo de los pozos: si el mago la toca, reaparece.


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("jugador") and body.has_method("reaparecer"):
		body.reaparecer()
