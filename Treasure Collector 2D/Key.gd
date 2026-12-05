extends Area2D

# Signal emitted when the key is collected (also awards 30 points)
signal collected(points_value: int, is_goal: bool)

@export var points: int = 30


func _ready() -> void:
	add_to_group("collectibles")
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		# Unlock all doors in the current level
		get_tree().call_group("doors", "unlock")
		collected.emit(points, false)
		queue_free()
