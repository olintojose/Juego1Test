extends CanvasLayer

@onready var etiqueta: Label = $Etiqueta


func _ready() -> void:
	# Muestra el valor actual y se mantiene al día con cada cambio.
	_actualizar(Juego.monedas)
	Juego.monedas_cambiado.connect(_actualizar)


func _actualizar(total: int) -> void:
	etiqueta.text = "Monedas: %d" % total
