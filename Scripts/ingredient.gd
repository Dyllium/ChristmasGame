class_name ingredient extends Area2D

@export var onScreenNotifier: VisibleOnScreenNotifier2D
@export var fallSpeed: int = 200
@export var ingredientName: String = ""

func _ready() -> void:
	onScreenNotifier.screen_exited.connect(_on_screen_left)
	
func _process(delta: float) -> void:
	position.y += fallSpeed * delta
	
func _on_screen_left():
	queue_free()
