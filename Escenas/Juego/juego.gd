extends Node

## Estado global de la partida (autoload "Juego").
## Cualquier nodo puede sumar monedas con Juego.sumar_moneda() y el HUD se
## actualiza escuchando la señal monedas_cambiado.

signal monedas_cambiado(total: int)

var monedas: int = 0


func sumar_moneda(cantidad: int = 1) -> void:
	monedas += cantidad
	monedas_cambiado.emit(monedas)


func reiniciar() -> void:
	monedas = 0
	monedas_cambiado.emit(monedas)
