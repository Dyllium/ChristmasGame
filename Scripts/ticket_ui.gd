extends Control

@onready var score: Label = $Score
@onready var ticketbox: VBoxContainer = $Ticketbox
@onready var main: Node2D = $".."

@export var items: Array[ItemData] = []

var lookup: Dictionary = {}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for item in items:
		if item != null:
			lookup[item.ingredient_name] = item


func _on_order_manager_new_order(new_order: Dictionary) -> void:
	for child in ticketbox.get_children():
		child.queue_free()
	
	for key in new_order.keys():
		var amount: int = new_order[key]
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

		ticketbox.add_child(icon)
		icon.add_child(label)
		

func _on_order_manager_change_score(amount: int) -> void:
	score.text = "Score: " + str(main.score)
