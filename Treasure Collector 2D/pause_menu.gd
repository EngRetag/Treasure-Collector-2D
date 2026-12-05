extends CanvasLayer

@onready var pause_button: Button = $PauseButton
@onready var pause_panel: PanelContainer = $PausePanel
@onready var resume_button: Button = $PausePanel/VBoxContainer/ResumeButton
@onready var restart_button: Button = $PausePanel/VBoxContainer/RestartButton
@onready var main_menu_button: Button = $PausePanel/VBoxContainer/MainMenuButton
@onready var exit_button: Button = $PausePanel/VBoxContainer/ExitButton

# Confirmation Dialog UI (Error Prevention)
@onready var confirm_panel: PanelContainer = $ConfirmPanel
@onready var confirm_label: Label = $ConfirmPanel/VBoxContainer/ConfirmLabel
@onready var yes_button: Button = $ConfirmPanel/VBoxContainer/ButtonsRow/YesButton
@onready var no_button: Button = $ConfirmPanel/VBoxContainer/ButtonsRow/NoButton

@onready var win_panel: Control = get_node_or_null("WinPanel")
@onready var game_over_panel: Control = get_node_or_null("GameOverPanel")

var pending_action: String = ""


func _ready() -> void:
	# Keep HUD active even when the game world is paused
	process_mode = Node.PROCESS_MODE_ALWAYS
	pause_panel.visible = false
	confirm_panel.visible = false

	pause_button.pressed.connect(toggle_pause)
	resume_button.pressed.connect(resume_game)
	restart_button.pressed.connect(_on_restart_pressed)
	main_menu_button.pressed.connect(_on_main_menu_pressed)
	exit_button.pressed.connect(_on_exit_pressed)

	yes_button.pressed.connect(_on_confirm_yes)
	no_button.pressed.connect(_on_confirm_no)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		# Do not open pause menu if Win or Game Over screen is already open
		if (win_panel != null and win_panel.visible) or (game_over_panel != null and game_over_panel.visible):
			return
		# If confirmation dialog is open, ESC cancels it and returns to Pause Menu
		if confirm_panel.visible:
			_on_confirm_no()
			get_viewport().set_input_as_handled()
			return
		toggle_pause()
		get_viewport().set_input_as_handled()


func toggle_pause() -> void:
	if get_tree().paused:
		resume_game()
	else:
		pause_game()


func pause_game() -> void:
	get_tree().paused = true
	confirm_panel.visible = false
	pause_panel.visible = true


func resume_game() -> void:
	confirm_panel.visible = false
	pause_panel.visible = false
	get_tree().paused = false


func _ask_confirmation(action_name: String, message: String) -> void:
	pending_action = action_name
	confirm_label.text = message
	pause_panel.visible = false
	confirm_panel.visible = true


func _on_restart_pressed() -> void:
	_ask_confirmation("restart", "Are you sure you want to restart?")


func _on_main_menu_pressed() -> void:
	_ask_confirmation("main_menu", "Return to Main Menu?\nCurrent progress will be lost.")


func _on_exit_pressed() -> void:
	_ask_confirmation("exit", "Are you sure you want to exit?")


func _on_confirm_yes() -> void:
	confirm_panel.visible = false
	get_tree().paused = false
	if pending_action == "restart":
		GameManager.reset_game()
		get_tree().change_scene_to_file("res://MainLevel.tscn")
	elif pending_action == "main_menu":
		if ResourceLoader.exists("res://MainMenu.tscn"):
			get_tree().change_scene_to_file("res://MainMenu.tscn")
		else:
			GameManager.reset_game()
			get_tree().change_scene_to_file("res://MainLevel.tscn")
	elif pending_action == "exit":
		get_tree().quit()


func _on_confirm_no() -> void:
	pending_action = ""
	confirm_panel.visible = false
	pause_panel.visible = true
