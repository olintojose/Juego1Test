extends CharacterBody2D

## Velocidad de patrulla (px/s).
const VELOCIDAD := 40.0

## Dirección actual: -1 izquierda, +1 derecha.
var direccion := -1

@onready var sprite: Sprite2D = $Sprite2D
@onready var rayo_borde: RayCast2D = $RayCastBorde


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Gira al chocar con una pared o al llegar al borde de la plataforma
	# (el rayo deja de detectar suelo delante de él).
	if is_on_wall() or (is_on_floor() and not rayo_borde.is_colliding()):
		_girar()

	velocity.x = direccion * VELOCIDAD
	move_and_slide()


func _girar() -> void:
	direccion *= -1
	sprite.flip_h = direccion > 0
	# Mueve el rayo al frente según la nueva dirección.
	rayo_borde.position.x = absf(rayo_borde.position.x) * direccion


func _on_detector_body_entered(body: Node2D) -> void:
	if not body.is_in_group("jugador"):
		return
	# Pisado desde arriba (el jugador viene cayendo y está por encima).
	if body.global_position.y < global_position.y - 6.0 and body.velocity.y >= 0.0:
		if body.has_method("rebotar"):
			body.rebotar()
		queue_free()
	elif body.has_method("reaparecer"):
		# Contacto lateral: el jugador muere.
		body.reaparecer()
