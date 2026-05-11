extends CharacterBody2D

# MOVEMENT / JUMP SETTINGS
@export var move_speed := 200
@export var max_jump_power := 800
@export var charge_speed := 600
@export var gravity := 900

# Horizontal scaling (affects jump distance)
@export var horizontal_multiplier := 0.6

# LIVES
@export var max_lives := 3
var lives := 3

# NODES
@onready var anim = $AnimatedSprite2D
@onready var jump_sound = $JumpSound
@onready var land_sound = $LandSound

# STATE
var jump_charge := 0
var charging := false
var facing_dir := 1  # 1 = right, -1 = left
var was_in_air := false


func _ready():
	lives = max_lives


func _physics_process(delta):
	handle_gravity(delta)
	handle_movement(delta)
	handle_jump(delta)
	update_animation()

	move_and_slide()

	# Landing sound
	if was_in_air and is_on_floor():
		land_sound.play()

	# Track air state
	was_in_air = not is_on_floor()
	


# GRAVITY
func handle_gravity(delta):
	if not is_on_floor():
		velocity.y += gravity * delta


# MOVEMENT (LEFT/RIGHT)
func handle_movement(delta):
	if is_on_floor():
		if charging:
			# FULLY FREEZE player while charging
			velocity.x = 0
		else:
			var dir = Input.get_axis("left", "right")
			velocity.x = dir * move_speed

			if dir != 0:
				facing_dir = sign(dir)
	else:
		# In air: keep existing velocity (no control)
		pass


# JUMP (CHARGE SYSTEM)
func handle_jump(delta):
	if is_on_floor():
		if Input.is_action_pressed("jump"):
			
			# ⚡ Instant stop on first frame of charging
			if not charging:
				velocity.x = 0

			charging = true
			
			# Build charge
			jump_charge += charge_speed * delta
			jump_charge = clamp(jump_charge, 0, max_jump_power)

			# Play jump animation WHILE holding
			if anim.animation != "jump":
				anim.play("jump")

		elif Input.is_action_just_released("jump") and charging:
			jump()
			charging = false
			jump_charge = 0


func jump():
	# Play jump sound
	jump_sound.play()

	# Vertical launch
	velocity.y = -jump_charge
	
	# Horizontal launch (based on facing direction + charge)
	velocity.x = facing_dir * jump_charge * horizontal_multiplier

	# Lock facing direction visually
	anim.flip_h = facing_dir < 0


# ANIMATIONS
func update_animation():
	# Don't override animation while charging
	if charging:
		return

	if not is_on_floor():
		if anim.animation != "jump":
			anim.play("jump")
	elif abs(velocity.x) > 10:
		if anim.animation != "walk":
			anim.play("walk")
	else:
		if anim.animation != "idle":
			anim.play("idle")

	anim.flip_h = facing_dir < 0


# RESPAWN
func respawn():
	global_position = Vector2(100, 100)
	velocity = Vector2.ZERO


func take_damage():
	GameManager.take_damage()
	#respawn()
