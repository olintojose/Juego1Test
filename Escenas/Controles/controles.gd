extends CanvasLayer

## Botones táctiles en pantalla para Android.
## Solo se muestran en dispositivos con pantalla táctil; en PC se ocultan
## (ahí se juega con teclado). Cada TouchScreenButton dispara su acción del
## mapa de entradas, así que no hace falta tocar el código del jugador.

const MARGEN := 40.0
const TAM := 128.0
const SEPARACION := 24.0

@onready var izquierda: TouchScreenButton = $Izquierda
@onready var derecha: TouchScreenButton = $Derecha
@onready var salto: TouchScreenButton = $Salto


func _ready() -> void:
	var tactil := DisplayServer.is_touchscreen_available()
	izquierda.visible = tactil
	derecha.visible = tactil
	salto.visible = tactil

	get_viewport().size_changed.connect(_acomodar)
	_acomodar()


func _acomodar() -> void:
	var v: Vector2 = get_viewport().get_visible_rect().size
	var y := v.y - MARGEN - TAM
	izquierda.position = Vector2(MARGEN, y)
	derecha.position = Vector2(MARGEN + TAM + SEPARACION, y)
	salto.position = Vector2(v.x - MARGEN - TAM, y)
