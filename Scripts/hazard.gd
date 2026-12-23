class_name hazard extends Area2D

@export var onScreenNotifier: VisibleOnScreenNotifier2D
@export var data: ItemData
@export var fallSpeed: int = 200

func _ready() -> void:
	onScreenNotifier.screen_exited.connect(_on_screen_left)
	z_index = -1
	
func _process(delta: float) -> void:
	position.y += fallSpeed * delta
	
func _on_screen_left():
	queue_free()
