class_name order_manager extends Node2D

var currentOrder = {
	marshmallow = 2,
	peppermint = 0,
	chocolate = 0,
}

signal orderFailed

func check_order(contents: Dictionary, lastItem: String):
	if contents.get(lastItem, 0) > currentOrder.get(lastItem, 0):
		print("u suck")
		orderFailed.emit()
	elif contents == currentOrder:
		print("order completed")
	else:
		print("keep going")
