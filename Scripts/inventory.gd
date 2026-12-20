extends Node

var mugContents = {
	marshmallow = 0,
	peppermint = 0,
	chocolate = 0,
}

signal checkOrder(contents: Dictionary, lastItem: String)

func _on_mug_add_item(ingredient_name: String) -> void:
	if mugContents.has(ingredient_name):
		mugContents[ingredient_name] += 1
		checkOrder.emit(mugContents, ingredient_name)

func order_failed():
	for key in mugContents.keys():
		mugContents[key] = 0
