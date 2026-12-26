extends CharacterBody2D

@onready var sprite2D: Sprite2D = $Sprite2D

const MAX_SPEED: float = 500
const ACCELERATION: float = 2000
const FRICTION: float = 3000
const GRAVITY: float = 980
const JUMP_FORCE: float = 400

var scalePhase: float
var rotationPhase: float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	move_player(delta)
	if Input.is_action_just_pressed("reset"):
		get_tree().reload_current_scene()


func move_player(delta: float):
	var dir: float = Input.get_axis("left","right")
	var targetSpeed: float = dir * MAX_SPEED
	if dir:
		velocity.x = move_toward(velocity.x, targetSpeed, ACCELERATION * delta)
		sin_scale_animation(delta, 1, 1.1, 10)
		sin_rotation_animation(delta, -5, 5, 12)
	else:
		velocity.x = move_toward(velocity.x, 0, FRICTION * delta)
		sin_scale_animation(delta, 1, 1.1, 3)
		sin_rotation_animation(delta, -5, 5, 1.5)
	move_and_slide()
	
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y -= JUMP_FORCE
	
	if !is_on_floor():
		velocity.y += GRAVITY * delta

func sin_scale_animation(delta: float, min_scale: float, max_scale: float, frequency: float):
	scalePhase = fmod(scalePhase + frequency * delta, TAU)
	
	var midpoint:= (min_scale + max_scale) * 0.5
	var amplitude:= (max_scale - min_scale) * 0.5
	sprite2D.scale.y = midpoint + amplitude * cos(scalePhase)

func sin_rotation_animation(delta:float, min_rotation: float, max_rotation: float, frequency: float):
	rotationPhase = fmod(rotationPhase + frequency * delta, TAU)
	
	var midpoint:= (min_rotation + max_rotation) * 0.5
	var amplitude:= (max_rotation - min_rotation) * 0.5
	sprite2D.rotation_degrees = midpoint + amplitude * sin(rotationPhase)
