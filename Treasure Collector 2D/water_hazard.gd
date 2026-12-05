extends Area2D

# Safe ground position where the player respawns after falling in this water pit
@export var respawn_position: Vector2 = Vector2(100.0, 300.0)


func _ready() -> void:
	# Connect the body_entered signal automatically when the game starts
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player" and not body.is_hurt:
		# Show hurt animation as immediate visual feedback and deduct 1 heart
		body.is_hurt = true
		body.velocity = Vector2.ZERO
		GameManager.lose_life()
		await get_tree().create_timer(0.35).timeout
		if is_instance_valid(body):
			body.is_hurt = false
			body.global_position = respawn_position
