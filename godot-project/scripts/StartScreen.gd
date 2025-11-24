extends Control

@onready var title_label: Label = $VBoxContainer/TitleLabel
@onready var start_button: Button = $VBoxContainer/StartButton
@onready var customization_button: Button = $VBoxContainer/CustomizationButton
@onready var missions_button: Button = $VBoxContainer/MissionsButton
@onready var difficulty_button: Button = $VBoxContainer/DifficultyButton
@onready var close_button: Button = $VBoxContainer/CloseButton
@onready var difficulty_label: Label = $VBoxContainer/DifficultyLabel

func _ready():
    # Connect button signals
    start_button.pressed.connect(_on_start_pressed)
    customization_button.pressed.connect(_on_customization_pressed)
    missions_button.pressed.connect(_on_missions_pressed)
    difficulty_button.pressed.connect(_on_difficulty_pressed)
    close_button.pressed.connect(_on_close_pressed)
    
    # Update difficulty display
    difficulty_label.text = "Difficulty: %s" % Global.current_difficulty

func _on_start_pressed():
    get_tree().change_scene_to_file("res://scenes/Main.tscn")

func _on_customization_pressed():
    get_tree().change_scene_to_file("res://scenes/CustomizationScreen.tscn")

func _on_missions_pressed():
    get_tree().change_scene_to_file("res://scenes/MissionsScreen.tscn")

func _on_difficulty_pressed():
    # Cycle through difficulties
    var difficulties = ["Easy", "Normal", "Hard", "Extreme"]
    var current_index = difficulties.find(Global.current_difficulty)
    current_index = (current_index + 1) % difficulties.size()
    Global.current_difficulty = difficulties[current_index]
    difficulty_label.text = "Difficulty: %s" % Global.current_difficulty

func _on_close_pressed():
    get_tree().quit()