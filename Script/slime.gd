extends Node2D

const speed = 60
var direction = 1
var health = 1

@onready var ray_castright = $RayCastright
@onready var ray_castleft = $RayCastleft
@onready var animated_sprite_2d = $AnimatedSprite2D


func _process(delta):
	if ray_castright.is_colliding():
		direction = -1
		animated_sprite_2d.flip_h = true
	if ray_castleft.is_colliding():
		direction = 1 
		animated_sprite_2d.flip_h = false
	position.x += direction * speed * delta


func _on_getdamage_body_entered(body):
	print("hit")
