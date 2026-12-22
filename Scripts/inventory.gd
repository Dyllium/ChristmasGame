extends Node


@onready var mugbox: VBoxContainer = $"../../UI/Mugbox"

@export var items: Array[ItemData] = []

var lookup: Dictionary = {}

var mugContents = {
	marshmallow = 0,
	peppermint = 0,
	chocolate = 0,
}

signal checkOrder(contents: Dictionary, lastItem: String)
signal hazardCaught

func _ready() -> void:
	for item in items:
		if item != null:
			lookup[item.ingredient_name] = item

func _on_mug_add_item(ingredient_name: String) -> void:
	if mugContents.has(ingredient_name):
		mugContents[ingredient_name] += 1
		checkOrder.emit(mugContents, ingredient_name)
		visual_mug_content()

func clear_contents():
	for key in mugContents.keys():
		mugContents[key] = 0
	visual_mug_content()

func visual_mug_content():
	for child in mugbox.get_children():
		child.queue_free()
	
	for key in mugContents.keys():
		var amount: int = mugContents[key]
		if amount <= 0:
			continue
		
		var icon := TextureRect.new()
		icon.texture = lookup[key].icon
		icon.custom_minimum_size = Vector2(64, 64)
		icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		
		var label := Label.new()
		label.text = str(amount)
		label.modulate = Color(0,0,0)
		label.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT) # corner badge

		mugbox.add_child(icon)
		icon.add_child(label)


func _on_mug_clear_contents() -> void:
	clear_contents()
	hazardCaught.emit()
