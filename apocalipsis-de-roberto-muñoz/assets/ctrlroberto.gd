extends CharacterBody2D

@onready var roberto = $body
var direction = 0
var speed = 0
var gravity = 400
var jumpPower = 500

func _physics_process(delta: float) -> void:
	if is_on_floor():
		moveOnFloor()
	else:
		moveOnAir(delta)
	move_and_slide()
	


func moveOnFloor():
	roberto.flip_h = Input.is_action_pressed("caminarI")
	if Input.is_action_pressed("caminarD"):
		walking(1)
	elif Input.is_action_pressed("caminarI"):
		walking(-1)
	else:
		jumping()
		roberto.play("idle")
		direction = 0
		speed = 0
	velocity.x = speed * direction

func walking(dir):
	direction = dir
	roberto.play("walk")
	speed = 400
	jumping()
	
func jumping():
	if Input.is_action_just_pressed("jump"):
		velocity.y -= jumpPower

func moveOnAir(delta):
	roberto.play("jump")
	roberto.flip_h = Input.is_action_pressed("caminarI")
	if Input.is_action_pressed("caminarD"):
		direction = 1
		speed = 400
	elif Input.is_action_pressed("caminarI"):
		direction = -1
		speed = 400
	else:
		speed = 0
	velocity.x = speed * direction
	velocity.y += gravity * delta
	
