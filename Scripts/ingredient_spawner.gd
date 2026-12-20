extends Node2D

@export var ingredients: Array[PackedScene] = []

@onready var screenSize: Vector2 = get_viewport().size

func _on_timer_timeout() -> void:
	var ingredientInstance = ingredients.pick_random().instantiate()
	var positionX = randf_range(0, screenSize.x)
	position.x = positionX
	get_tree().current_scene.add_child(ingredientInstance)
	ingredientInstance.global_position = global_position
