extends Area2D

signal add_item(ingredient_name: String)
signal clear_contents

var rotationPhase: float 

@onready var player: CharacterBody2D = $".."

func _process(delta: float) -> void:
	if player.velocity != Vector2.ZERO:
		sin_rotation_animation(delta, -3, 3, 8)
	else:
		sin_rotation_animation(delta, -2, 2, 1.5)

func _on_area_entered(area: Area2D) -> void:
	if area is ingredient:
		add_item.emit(area.data.ingredient_name)
		area.queue_free()
	if area is hazard:
		clear_contents.emit()
		area.queue_free()
	scale = lerp(Vector2(1.0,1.0), Vector2(0.95,0.95), 0.8)
	await get_tree().create_timer(0.1).timeout
	scale = lerp(Vector2(0.95,0.95), Vector2(1.0,1.0), 0.8)

func sin_rotation_animation(delta:float, min_rotation: float, max_rotation: float, frequency: float):
	rotationPhase = fmod(rotationPhase + frequency * delta, TAU)
	
	var midpoint:= (min_rotation + max_rotation) * 0.5
	var amplitude:= (max_rotation - min_rotation) * 0.5
	rotation_degrees = midpoint + amplitude * sin(rotationPhase)
