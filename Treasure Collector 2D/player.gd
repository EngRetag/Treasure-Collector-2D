extends CharacterBody2D

# Movement speed, original jump force, and double jump boost
const SPEED: float = 250.0
const JUMP_VELOCITY: float = -400.0
const DOUBLE_JUMP_VELOCITY: float = -450.0
const MAX_JUMPS: int = 2

# Get the default gravity from Project Settings
var gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")

# Reference to the AnimatedSprite2D child node
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

# State tracking variables
var jump_count: int = 0
var is_hurt: bool = false
var was_w_pressed: bool = false


func _physics_process(delta: float) -> void:
	# 1. Apply gravity when in the air, or reset jump counter when on the floor
	if is_on_floor():
		jump_count = 0
	else:
		velocity.y += gravity * delta

	# 2. Detect jump input (Space, Up Arrow, or single press of W)
	var w_just_pressed: bool = Input.is_key_pressed(KEY_W) and not was_w_pressed
	was_w_pressed = Input.is_key_pressed(KEY_W)
	var jump_pressed: bool = Input.is_action_just_pressed("ui_accept") or Input.is_action_just_pressed("ui_up") or w_just_pressed

	# 3. Handle First Jump (original height) and Second Jump (extra boost in air)
	if jump_pressed and jump_count < MAX_JUMPS:
		if jump_count == 0:
			velocity.y = JUMP_VELOCITY
		else:
			velocity.y = DOUBLE_JUMP_VELOCITY
		jump_count += 1
		SoundManager.play_jump()

	# 4. Handle Left and Right movement (Arrow keys or A/D keys)
	var direction: float = Input.get_axis("ui_left", "ui_right")
	if direction == 0.0:
		if Input.is_key_pressed(KEY_A):
			direction = -1.0
		elif Input.is_key_pressed(KEY_D):
			direction = 1.0

	if direction != 0.0:
		velocity.x = direction * SPEED
		animated_sprite.flip_h = direction < 0.0
	else:
		velocity.x = move_toward(velocity.x, 0.0, SPEED)

	# 5. Move the player and handle collisions
	move_and_slide()

	# 6. Prevent the player from walking off the left edge of the level
	if global_position.x < 32.0:
		global_position.x = 32.0

	# 7. Update character animations for visual feedback
	update_animation(direction)


func update_animation(direction: float) -> void:
	if is_hurt:
		animated_sprite.play("hit")
		return

	if not is_on_floor():
		animated_sprite.play("jump")
	elif direction != 0.0:
		animated_sprite.play("walk")
	else:
		animated_sprite.play("idle")
