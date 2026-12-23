class_name ingredient extends Area2D

@export var onScreenNotifier: VisibleOnScreenNotifier2D
@export var data: ItemData
@export var fallSpeed: int = 200
@export var min_angle: float = -20
@export var max_angle: float = 20
var frequency: float = 3

var phase: float

func _ready() -> void:
	onScreenNotifier.screen_exited.connect(_on_screen_left)
	frequency = randf_range(2, 10)
	z_index = -1
	
func _process(delta: float) -> void:
	position.y += fallSpeed * delta
	
	phase = fmod(phase + frequency * delta, TAU)
	var midpoint:= (min_angle + max_angle) * 0.5
	var amplitude:= (max_angle - min_angle) * 0.5
	rotation_degrees = midpoint + amplitude * sin(phase)
	
func _on_screen_left():
	queue_free()
