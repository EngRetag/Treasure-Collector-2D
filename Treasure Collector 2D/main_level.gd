extends Node2D

# UI References inside HUD
@onready var score_label: Label = $HUD/ScoreLabel
@onready var keys_label: Label = get_node_or_null("HUD/KeysContainer/KeysLabel")
@onready var level_label: Label = get_node_or_null("HUD/LevelLabel")
@onready var hearts: Array[TextureRect] = [
	$HUD/HeartsContainer/Heart1,
	$HUD/HeartsContainer/Heart2,
	$HUD/HeartsContainer/Heart3
]

# Win & Celebration Panel UI
@onready var win_panel: PanelContainer = $HUD/WinPanel
@onready var win_title_label: Label = $HUD/WinPanel/VBoxContainer/TitleLabel
@onready var final_score_label: Label = $HUD/WinPanel/VBoxContainer/FinalScoreLabel
@onready var next_level_button: Button = $HUD/WinPanel/VBoxContainer/NextLevelButton
@onready var celebration_particles: CPUParticles2D = get_node_or_null("HUD/CelebrationParticles")

# Game Over & Revive UI
@onready var game_over_panel: PanelContainer = $HUD/GameOverPanel
@onready var game_over_score_label: Label = $HUD/GameOverPanel/VBoxContainer/GameOverScoreLabel
@onready var revive_button: Button = $HUD/GameOverPanel/VBoxContainer/ReviveButton
@onready var restart_button: Button = $HUD/GameOverPanel/VBoxContainer/RestartButton

@onready var player: CharacterBody2D = $Player

# Drag full and empty heart images from Assets/UI into the Inspector
@export var full_heart_texture: Texture2D
@export var empty_heart_texture: Texture2D
@export var current_level: int = 1
@export var next_level_path: String = "res://Level2.tscn"
@export var is_final_level: bool = false

var level_won: bool = false


func _ready() -> void:
	get_tree().paused = false
	win_panel.visible = false
	game_over_panel.visible = false

	# Update current level display in HUD
	if level_label != null:
		level_label.text = "Level " + str(current_level) + " / 3"

	# Every level starts with full 3 hearts, while score and keys carry over
	GameManager.reset_level_lives()

	# Connect to GameManager signals
	GameManager.score_changed.connect(_on_score_changed)
	GameManager.lives_changed.connect(_on_lives_changed)
	GameManager.keys_changed.connect(_on_keys_changed)
	GameManager.game_over.connect(_on_game_over)

	# Initialize UI display
	_on_score_changed(GameManager.score)
	_on_lives_changed(GameManager.lives)
	_on_keys_changed(GameManager.keys)

	# Connect all collectibles (Coins, Gems, Key)
	for item in get_tree().get_nodes_in_group("collectibles"):
		if item.has_signal("collected"):
			item.collected.connect(_on_item_collected)

	# Connect the Door's level_completed signal
	for door in get_tree().get_nodes_in_group("doors"):
		if door.has_signal("level_completed"):
			door.level_completed.connect(_on_level_completed)

	# Connect Buttons
	next_level_button.pressed.connect(_on_next_level_pressed)
	revive_button.pressed.connect(_on_revive_pressed)
	restart_button.pressed.connect(_on_restart_pressed)


func _on_item_collected(points_value: int, _is_goal: bool) -> void:
	GameManager.add_score(points_value)


func _on_score_changed(new_score: int) -> void:
	score_label.text = "Score: " + str(new_score)


func _on_keys_changed(new_keys: int) -> void:
	if keys_label != null:
		keys_label.text = str(new_keys) + " / " + str(GameManager.MAX_KEYS)


func _on_lives_changed(new_lives: int) -> void:
	for i in range(hearts.size()):
		if i < new_lives:
			if full_heart_texture != null:
				hearts[i].texture = full_heart_texture
			hearts[i].modulate = Color(1, 1, 1, 1)
		else:
			if empty_heart_texture != null:
				hearts[i].texture = empty_heart_texture
			else:
				hearts[i].modulate = Color(0.3, 0.3, 0.3, 0.5)


func _on_game_over() -> void:
	if is_instance_valid(player):
		player.set_physics_process(false)
		player.visible = false

	game_over_score_label.text = "Your Score: " + str(GameManager.score)
	revive_button.text = "Continue (+1 Heart - " + str(GameManager.HEART_COST) + " pts)"
	revive_button.disabled = not GameManager.can_buy_heart()
	game_over_panel.visible = true


func _on_revive_pressed() -> void:
	if GameManager.buy_heart():
		game_over_panel.visible = false
		if is_instance_valid(player):
			player.visible = true
			player.set_physics_process(true)


func _on_restart_pressed() -> void:
	get_tree().paused = false
	GameManager.reset_game()
	get_tree().change_scene_to_file("res://MainLevel.tscn")


func _on_level_completed() -> void:
	if level_won:
		return
	level_won = true

	if is_instance_valid(player):
		player.set_physics_process(false)
		player.visible = false

	# Award the level's key to the persistent HUD counter and play victory sound
	GameManager.add_key()
	SoundManager.play_win()

	if is_final_level:
		# Grand Finale celebration screen after beating Level 3
		win_title_label.text = "Congratulations!\nAll 3 Keys Collected!"
		final_score_label.text = "Final Score: " + str(GameManager.score)
		next_level_button.text = "Play Again"
		if celebration_particles != null:
			celebration_particles.emitting = true
	else:
		final_score_label.text = "Final Score: " + str(GameManager.score)

	win_panel.visible = true


func _on_next_level_pressed() -> void:
	get_tree().paused = false
	if is_final_level:
		GameManager.reset_game()
		get_tree().change_scene_to_file("res://MainLevel.tscn")
	elif ResourceLoader.exists(next_level_path):
		get_tree().change_scene_to_file(next_level_path)
	else:
		get_tree().reload_current_scene()
