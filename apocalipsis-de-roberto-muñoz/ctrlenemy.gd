extends CharacterBody2D
class_name Enemy

var speed = 200
var player = null
var hp = 3
var dead = false

@onready var anim = $AnimatedSprite2D

func _process(delta):
	if dead:
		return
	follow()
func follow():
	if player != null:
			velocity = position.direction_to(player.position) * speed
	move_and_slide()
func take_damage(demage):
	if dead:
		return
	hp -= demage
	
	anim.play("hit")
	
	if hp <= 0:
		die()
func die():
	dead = true
	
	velocity = Vector2.ZERO
	
	anim.play("death")
	
	await anim.animation_finished
	
	queue_free()
	



func _on_area_2d_body_entered(body: Node2D) -> void:
		if body.is_in_group("player"):
			player = body

func _on_area_2d_body_exited(body: Node2D) -> void:
		if body.is_in_group("player"):
			player = null
