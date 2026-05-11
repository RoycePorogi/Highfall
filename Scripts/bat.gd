extends CharacterBody2D

@export var speed := 180

var player = null
var can_attack = true
var player_in_attack_area = false

@onready var anim = $AnimatedSprite2D
@onready var timer = $Timer


func _physics_process(delta):

	# IMPORTANT:
	# Flying enemy = NO gravity EVER
	velocity = Vector2.ZERO

	if player:

		# Direction to player
		var dir = (player.global_position - global_position).normalized()

		# Flying movement
		velocity = dir * speed

		# Face player
		anim.flip_h = player.global_position.x < global_position.x

		# Play fly animation
		if can_attack:
			if anim.animation != "fly":
				anim.play("fly")

		# Attack when inside attack area
		if player_in_attack_area:
			attack()

	# Proper collision movement
	move_and_slide()


func attack():

	if can_attack and player:

		can_attack = false

		# Stop while attacking
		velocity = Vector2.ZERO

		# Face player
		anim.flip_h = player.global_position.x < global_position.x

		anim.play("attack")

		# Damage player
		if player.has_method("take_damage"):
			player.take_damage()

		timer.start()


func _on_timer_timeout():
	can_attack = true


# Detection Area
func _on_detection_area_body_entered(body):
	if body.name == "Player":
		player = body


func _on_detection_area_body_exited(body):
	if body.name == "Player":
		player = null


# Attack Area
func _on_attack_area_body_entered(body):
	if body.name == "Player":
		player_in_attack_area = true


func _on_attack_area_body_exited(body):
	if body.name == "Player":
		player_in_attack_area = false
