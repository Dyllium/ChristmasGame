extends Area2D

signal add_item(ingredient_name: String)

func _on_area_entered(area: Area2D) -> void:
	if area is ingredient:
		add_item.emit(area.data.ingredient_name)
		area.queue_free()
