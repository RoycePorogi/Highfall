extends CharacterBody2D

@export var speed := 180
@export var wander_speed := 80
@export var wander_distance := 120
@export var wander_change_time := 2.0

var player = null
var can_attack = true
var player_in_attack_area = false

var start_position = Vector2.ZERO
var wander_direction = Vector2.ZERO
var wander_timer = 0.0

@onready var anim = $AnimatedSprite2D
@onready var timer = $Timer


func _ready():
	start_position = global_position
	choose_new_direction()


func _physics_process(delta):

	# Reset velocity every frame
	velocity = Vector2.ZERO


	# CHASE PLAYER
	if player:

		# ALWAYS face player
		anim.flip_h = player.global_position.x < global_position.x

		# Direction to player
		var dir = (player.global_position - global_position).normalized()

		# Flying movement
		velocity = dir * speed

		# Fly animation
		if can_attack:
			if anim.animation != "fly":
				anim.play("fly")

		# Attack when inside attack area
		if player_in_attack_area:
			attack()


	# RANDOM FLYING
	else:

		wander_timer -= delta

		# Pick new random direction
		if wander_timer <= 0:
			choose_new_direction()

		# Move around randomly
		velocity = wander_direction * wander_speed

		# Keep bat near start area
		if global_position.distance_to(start_position) > wander_distance:
			wander_direction = (start_position - global_position).normalized()

		# Face movement direction
		if velocity.x != 0:
			anim.flip_h = velocity.x < 0

		# Fly animation
		if anim.animation != "fly":
			anim.play("fly")

	# Proper flying movement
	move_and_slide()


func choose_new_direction():

	wander_timer = wander_change_time

	wander_direction = Vector2(
		randf_range(-1, 1),
		randf_range(-1, 1)
	).normalized()


func attack():

	if can_attack and player:

		can_attack = false

		# Stop while attacking
		velocity = Vector2.ZERO

		# ALWAYS face player during attack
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
