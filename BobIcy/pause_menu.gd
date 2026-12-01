extends CanvasLayer

func _ready() -> void:
	# Hide the menu when the game starts
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = false
	toggle_pause()
	$CenterContainer/VBoxContainer/ResumeButton.pressed.connect(_on_resume_button_pressed)
	$CenterContainer/VBoxContainer/RestartButton.pressed.connect(_on_restart_button_pressed)
	$CenterContainer/VBoxContainer/QuitButton.pressed.connect(_on_quit_button_pressed)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		toggle_pause()

func toggle_pause() -> void:
	var new_pause_state = !get_tree().paused
	get_tree().paused = new_pause_state
	visible = new_pause_state

func _on_resume_button_pressed() -> void:
	toggle_pause()

func _on_restart_button_pressed() -> void:
	# Always unpause before reloading or changing scenes
	get_tree().paused = false
	get_tree().reload_current_scene()

func _on_quit_button_pressed() -> void:
	get_tree().quit()
