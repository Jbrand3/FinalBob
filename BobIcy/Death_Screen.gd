extends CanvasLayer

@export var main_menu_path: String = "res://main_menu.tscn"
@onready var final_height_label: Label = find_child("FinalHeightLabel", true, false)
@onready var max_height_label: Label = find_child("MaxHeightLabel", true, false)
@onready var coins_label: Label = find_child("CoinsLabel", true, false)

func _ready() -> void:
	# Allow buttons to work even if the scene tree is paused
	process_mode = Node.PROCESS_MODE_ALWAYS
	$Control/VBoxContainer/RetryButton.pressed.connect(_on_retry_pressed)
	$Control/VBoxContainer/MainMenuButton.pressed.connect(_on_main_menu_pressed)
	if final_height_label:
		final_height_label.text = "Height Reached: %.1f m" % GameStats.current_height
	if max_height_label:
		max_height_label.text = "Highest Point: %.1f m" % GameStats.max_height
	if coins_label:
		coins_label.text = "Coins Collected: %d" % GameStats.coins
	

func _on_retry_pressed() -> void:
	GameStats.reset()
	get_tree().paused = false
	get_tree().reload_current_scene()

func _on_main_menu_pressed() -> void:
	GameStats.reset()
	get_tree().paused = false
	get_tree().change_scene_to_file(main_menu_path)
