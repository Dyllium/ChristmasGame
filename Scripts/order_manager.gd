class_name order_manager extends Node2D

var currentOrder = {
	marshmallow = 2,
	peppermint = 0,
	chocolate = 0,
}

var total: int = 0

signal clearMug
signal newOrder(new_order: Dictionary)
signal changeScore(amount: int)

func _ready() -> void:
	new_order()

func check_order(contents: Dictionary, lastItem: String):
	if contents.get(lastItem, 0) > currentOrder.get(lastItem, 0):
		print("u suck")
		changeScore.emit(-1)
		new_order()
	elif contents == currentOrder:
		print("good job")
		changeScore.emit(total)
		new_order()
	else:
		print("keep going")

func new_order():
	clearMug.emit()
	total = 0
	for key in currentOrder.keys():
		var amount: int = randi() % 3
		currentOrder[key] = amount
		total += amount
	if total == 0:
		var pick = currentOrder.keys().pick_random()
		currentOrder[pick] = 1
		
	newOrder.emit(currentOrder)
	print(currentOrder)

func hazard_clear():
	new_order()
	changeScore.emit(-1)
