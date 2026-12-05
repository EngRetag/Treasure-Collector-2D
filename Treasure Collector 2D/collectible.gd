extends Area2D

# Signal emitted when the player collects this item
signal collected(points_value: int, is_goal: bool)

# Points awarded for collecting this item (10 for coin, 25 for gem)
@export var points: int = 10
# Set to true only for the final Win Star
@export var is_win_star: bool = false


func _ready() -> void:
	# Add to group so MainLevel can easily connect to all collectibles
	add_to_group("collectibles")
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		collected.emit(points, is_win_star)
		queue_free()
