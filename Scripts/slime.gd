extends CharacterBody2D

@export var speed := 120
@export var gravity := 1000
@export var jump_force := -250
@onready var edge_check_left = $LeftEdgeCheck
@onready var edge_check_right = $RightEdgeCheck

var player = null
var chasing = false
var can_attack = true

@onready var anim = $AnimatedSprite2D
@onready var timer = $Timer
@onready var slime_audio = $SlimeAudio

func _physics_process(delta):
	print(is_on_floor())
	velocity.y += gravity * delta

	if player:
		var dir = sign(player.global_position.x - global_position.x)

# prevent walking off edges
		if dir < 0 and not edge_check_left.is_colliding():
			dir = 1
		elif dir > 0 and not edge_check_right.is_colliding():
			dir = -1

		velocity.x = dir * speed

		anim.flip_h = dir < 0

		# hop movement
		if is_on_floor():
			velocity.y = jump_force

			# play slime movement sound
			if not slime_audio.playing:
				slime_audio.play()

		# animations
		if abs(velocity.x) > 10 and can_attack:
			if anim.animation != "move":
				anim.play("move")


	else:
		velocity.x = 0

		if anim.animation != "idle":
			anim.play("idle")

	move_and_slide()

func attack():

	if can_attack and player != null:

		can_attack = false

		# stop movement during attack
		velocity.x = 0

		# ✅ FIX: ALWAYS face player when attack animation starts
		if player:
			anim.flip_h = player.global_position.x < global_position.x

		# play attack animation
		anim.play("attack")

		# damage player
		player.take_damage()

		# start cooldown
		$Timer.start()

func _on_timer_timeout():
	can_attack = true

func _on_detection_area_body_entered(body):
	print("Entered:", body.name)
	if body.name == "Player":
		player = body

func _on_detection_area_body_exited(body):
	if body.name == "Player":
		player = null



func _on_attack_area_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		attack()
