extends Control

@onready var menu_panel: PanelContainer = $MenuPanel
@onready var start_button: Button = $MenuPanel/VBoxContainer/StartButton
@onready var instructions_button: Button = $MenuPanel/VBoxContainer/InstructionsButton
@onready var exit_button: Button = $MenuPanel/VBoxContainer/ExitButton
@onready var mute_button: Button = $MuteButton

# Instructions Overlay Panel
@onready var instructions_panel: PanelContainer = $InstructionsPanel
@onready var close_instructions_button: Button = $InstructionsPanel/VBoxContainer/CloseButton

# Exit Confirmation Dialog (Error Prevention)
@onready var confirm_panel: PanelContainer = $ConfirmPanel
@onready var confirm_label: Label = $ConfirmPanel/VBoxContainer/ConfirmLabel
@onready var yes_button: Button = $ConfirmPanel/VBoxContainer/ButtonsRow/YesButton
@onready var no_button: Button = $ConfirmPanel/VBoxContainer/ButtonsRow/NoButton


func _ready() -> void:
	get_tree().paused = false
	menu_panel.visible = true
	instructions_panel.visible = false
	confirm_panel.visible = false
	_update_mute_button_text()

	start_button.pressed.connect(_on_start_pressed)
	instructions_button.pressed.connect(_on_instructions_pressed)
	exit_button.pressed.connect(_on_exit_pressed)
	mute_button.pressed.connect(_on_mute_pressed)

	close_instructions_button.pressed.connect(_on_close_instructions_pressed)
	yes_button.pressed.connect(_on_confirm_yes)
	no_button.pressed.connect(_on_confirm_no)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		if instructions_panel.visible:
			_on_close_instructions_pressed()
		elif confirm_panel.visible:
			_on_confirm_no()


func _on_mute_pressed() -> void:
	SoundManager.toggle_mute()
	_update_mute_button_text()


func _update_mute_button_text() -> void:
	if SoundManager.is_muted:
		mute_button.text = "Sound: OFF"
	else:
		mute_button.text = "Sound: ON"


func _on_start_pressed() -> void:
	GameManager.reset_game()
	get_tree().change_scene_to_file("res://MainLevel.tscn")


func _on_instructions_pressed() -> void:
	menu_panel.visible = false
	instructions_panel.visible = true


func _on_close_instructions_pressed() -> void:
	instructions_panel.visible = false
	menu_panel.visible = true


func _on_exit_pressed() -> void:
	confirm_label.text = "Are you sure you want to exit?"
	menu_panel.visible = false
	confirm_panel.visible = true


func _on_confirm_yes() -> void:
	get_tree().quit()


func _on_confirm_no() -> void:
	confirm_panel.visible = false
	menu_panel.visible = true
