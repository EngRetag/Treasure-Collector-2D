extends Area2D

# Signal emitted when the player enters the unlocked door
signal level_completed

# Drag door_open.png and door_open_top.png into these slots in the Inspector
@export var open_bottom_texture: Texture2D
@export var open_top_texture: Texture2D

@onready var bottom_sprite: Sprite2D = $BottomSprite
@onready var top_sprite: Sprite2D = $TopSprite
@onready var hint_label: Label = $Label

var is_unlocked: bool = false


func _ready() -> void:
	add_to_group("doors")
	hint_label.visible = false
	body_entered.connect(_on_body_entered)


# Called automatically when the player collects the Key
func unlock() -> void:
	is_unlocked = true
	if open_bottom_texture != null:
		bottom_sprite.texture = open_bottom_texture
	if open_top_texture != null:
		top_sprite.texture = open_top_texture


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		if is_unlocked:
			level_completed.emit()
		else:
			# Show helpful HCI feedback if player forgot the key
			hint_label.visible = true
			await get_tree().create_timer(1.5).timeout
			if is_instance_valid(hint_label):
				hint_label.visible = false
