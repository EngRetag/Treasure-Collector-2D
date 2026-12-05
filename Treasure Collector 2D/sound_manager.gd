extends Node

@onready var jump_sound: AudioStreamPlayer = $JumpSound
@onready var coin_sound: AudioStreamPlayer = $CoinSound
@onready var key_sound: AudioStreamPlayer = $KeySound
@onready var hurt_sound: AudioStreamPlayer = $HurtSound
@onready var win_sound: AudioStreamPlayer = $WinSound
@onready var game_over_sound: AudioStreamPlayer = $GameOverSound
@onready var click_sound: AudioStreamPlayer = $ClickSound

var is_muted: bool = false


func _ready() -> void:
	# Keep sound effects working properly even while paused
	process_mode = Node.PROCESS_MODE_ALWAYS
	_connect_buttons_recursive(get_tree().root)
	get_tree().node_added.connect(_on_node_added)


func _connect_buttons_recursive(node: Node) -> void:
	_on_node_added(node)
	for child in node.get_children():
		_connect_buttons_recursive(child)


func _on_node_added(node: Node) -> void:
	if node is BaseButton:
		if not node.pressed.is_connected(play_click):
			node.pressed.connect(play_click)


func toggle_mute() -> bool:
	is_muted = not is_muted
	AudioServer.set_bus_mute(0, is_muted)
	return is_muted


func play_jump() -> void:
	if jump_sound.stream != null:
		jump_sound.play()


func play_coin() -> void:
	if coin_sound.stream != null:
		coin_sound.play()


func play_key() -> void:
	if key_sound.stream != null:
		key_sound.play()


func play_hurt() -> void:
	if hurt_sound.stream != null:
		hurt_sound.play()


func play_win() -> void:
	if win_sound.stream != null:
		win_sound.play()


func play_game_over() -> void:
	if game_over_sound.stream != null:
		game_over_sound.play()


func play_click() -> void:
	if click_sound.stream != null:
		click_sound.play()
