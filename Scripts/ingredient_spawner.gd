extends Node2D

@export var ingredients: Array[PackedScene] = []

@onready var screenSize: Vector2 = get_viewport().size
@onready var right: Marker2D = $Right
@onready var left: Marker2D = $Left

func _on_timer_timeout() -> void:
	var ingredientInstance = ingredients.pick_random().instantiate()
	var maxX:= maxf(left.global_position.x, right.global_position.x)
	var minX:= minf(left.global_position.x, right.global_position.x)
	var spawnX: float = randf_range(minX,maxX)
	ingredientInstance.global_position = Vector2(spawnX, global_position.y)
	get_tree().current_scene.add_child(ingredientInstance)
