extends Node2D
@onready var orderManager: order_manager = $OrderManager
@onready var inventory: Node = $Player/Inventory

func _ready() -> void:
	inventory.checkOrder.connect(orderManager.check_order)
	orderManager.orderFailed.connect(inventory.order_failed)
