extends Node2D
@onready var orderManager: order_manager = $OrderManager
@onready var inventory: Node = $Player/Inventory

var score: int = 0

func _ready() -> void:
	inventory.checkOrder.connect(orderManager.check_order)
	orderManager.clearMug.connect(inventory.clear_contents)
	inventory.hazardCaught.connect(orderManager.hazard_clear)


func _on_order_manager_change_score(amount: int) -> void:
		score += amount
