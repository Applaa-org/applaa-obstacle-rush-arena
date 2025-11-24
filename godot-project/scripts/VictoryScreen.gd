extends Control

@onready var title_label: Label = $VBoxContainer/TitleLabel
@onready var score_label: Label = $VBoxContainer/ScoreLabel
@onready var time_label: Label = $VBoxContainer/TimeLabel
@onready var combo_label: Label = $VBoxContainer/ComboLabel
@onready var restart_button: Button = $VBoxContainer/RestartButton
@onready var main_menu_button: Button = $VBoxContainer/MainMenuButton
@onready var close_button: Button = $VBoxContainer/CloseButton

func _ready():
    # Update stats
    score_label.text = "Final Score: %d" % Global.score
    time_label.text = "Time: %.1f seconds" % Global.time_elapsed
    combo_label.text = "Max Combo: x%d" % Global.combo
    
    # Connect buttons
    restart_button.pressed.connect(_on_restart_pressed)
    main_menu_button.pressed.connect(_on_main_menu_pressed)
    close_button.pressed.connect(_on_close_pressed)

func _on_restart_pressed():
    Global.reset_score()
    get_tree().change_scene_to_file("res://scenes/Main.tscn")

func _on_main_menu_pressed():
    Global.reset_score()
    get_tree().change_scene_to_file("res://scenes/StartScreen.tscn")

func _on_close_pressed():
    get_tree().quit()