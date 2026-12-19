extends CharacterBody2D

const MAX_SPEED: float = 500
const ACCELERATION: float = 2000
const FRICTION: float = 3000
const GRAVITY: float = 980
const JUMP_FORCE: float = 400


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	move_player(delta)

func move_player(delta: float):
	var dir: float = Input.get_axis("left","right")
	var targetSpeed: float = dir * MAX_SPEED
	if dir:
		velocity.x = move_toward(velocity.x, targetSpeed, ACCELERATION * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, FRICTION * delta)
	move_and_slide()
	
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y -= JUMP_FORCE
	
	if !is_on_floor():
		velocity.y += GRAVITY * delta
