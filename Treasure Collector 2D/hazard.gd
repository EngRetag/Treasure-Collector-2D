extends Area2D

# Knockback impulse applied to the player when hitting a spike or enemy
@export var knockback_up: float = -320.0
@export var knockback_side: float = 180.0
@export var invulnerability_time: float = 0.85

# Optional horizontal patrol movement (0 = stays stationary, like Cactus)
@export var move_distance: float = 0.0
@export var move_speed: float = 70.0

var start_position: Vector2
var direction: float = 1.0

@onready var anim_sprite: AnimatedSprite2D = get_node_or_null("AnimatedSprite2D")


func _ready() -> void:
	start_position = global_position
	body_entered.connect(_on_body_entered)
	# Face right initially when patrolling
	if move_distance > 0.0 and anim_sprite != null:
		anim_sprite.flip_h = true


func _process(delta: float) -> void:
	if move_distance > 0.0:
		global_position.x += direction * move_speed * delta
		if global_position.x >= start_position.x + move_distance:
			global_position.x = start_position.x + move_distance
			direction = -1.0
			if anim_sprite != null:
				anim_sprite.flip_h = false
		elif global_position.x <= start_position.x - move_distance:
			global_position.x = start_position.x - move_distance
			direction = 1.0
			if anim_sprite != null:
				anim_sprite.flip_h = true


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player" and not body.is_hurt:
		_damage_player(body)


func _damage_player(player: Node2D) -> void:
	player.is_hurt = true
	GameManager.lose_life()

	# Push the player slightly upward and away from the hazard
	var push_direction: float = sign(player.global_position.x - global_position.x)
	if push_direction == 0.0:
		push_direction = -1.0
	player.velocity = Vector2(push_direction * knockback_side, knockback_up)

	# Visual feedback: brief red tint during invulnerability frames
	player.modulate = Color(1.0, 0.45, 0.45, 0.8)

	await get_tree().create_timer(invulnerability_time).timeout

	if is_instance_valid(player):
		player.modulate = Color(1.0, 1.0, 1.0, 1.0)
		player.is_hurt = false
		# If the player is still touching the hazard after recovery, damage again
		if overlaps_body(player) and GameManager.lives > 0:
			_damage_player(player)
