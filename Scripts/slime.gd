extends CharacterBody2D

@export var speed := 120
@export var gravity := 1000
@export var jump_force := -250

var player = null
var chasing = false
var can_attack = true

@onready var anim = $AnimatedSprite2D
@onready var timer = $Timer

func _physics_process(delta):
	print(is_on_floor())
	velocity.y += gravity * delta

	if player:
		var dir = sign(player.global_position.x - global_position.x)

		velocity.x = dir * speed

		anim.flip_h = dir < 0

		# hop movement
		if is_on_floor():
			velocity.y = jump_force

		# animations
		if abs(velocity.x) > 10 and can_attack:
			if anim.animation != "move":
				anim.play("move")

		# attack if close
		if global_position.distance_to(player.global_position) < 95:
			attack()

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
