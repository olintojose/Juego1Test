extends CharacterBody2D

## Velocidad horizontal de desplazamiento (px/s).
const VELOCIDAD := 130.0
## Impulso vertical del salto (negativo = hacia arriba).
const FUERZA_SALTO := -320.0

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

## Posición donde reaparece el mago al morir (se fija al empezar el nivel).
var _pos_inicial: Vector2


func _ready() -> void:
	_pos_inicial = global_position


## Devuelve al mago a su posición inicial (por ahora, vidas infinitas).
func reaparecer() -> void:
	velocity = Vector2.ZERO
	global_position = _pos_inicial


## Pequeño impulso hacia arriba al pisar un enemigo.
func rebotar() -> void:
	velocity.y = FUERZA_SALTO * 0.8


func _physics_process(delta: float) -> void:
	# Gravedad: usa la gravedad por defecto del proyecto.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Salto: solo si el mago está tocando el suelo.
	if Input.is_action_just_pressed("saltar") and is_on_floor():
		velocity.y = FUERZA_SALTO

	# Movimiento horizontal (-1 izquierda, +1 derecha).
	var direccion := Input.get_axis("mover_izquierda", "mover_derecha")
	if direccion != 0.0:
		velocity.x = direccion * VELOCIDAD
		sprite.flip_h = direccion < 0.0
		sprite.play("caminar")
	else:
		velocity.x = move_toward(velocity.x, 0.0, VELOCIDAD)
		sprite.play("idle")

	move_and_slide()
