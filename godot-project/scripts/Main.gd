extends Node2D

@onready var player: Player = $Player
@onready var camera: Camera2D = $Camera2D
@onready var ui: Control = $UI
@onready var score_label: Label = $UI/ScoreLabel
@onready var combo_label: Label = $UI/ComboLabel
@onready var time_label: Label = $UI/TimeLabel
@onready var course_manager: CourseManager = $CourseManager

var game_time: float = 0.0
var is_paused: bool = false

func _ready():
    # Connect signals
    Global.score_changed.connect(_on_score_changed)
    Global.combo_changed.connect(_on_combo_changed)
    Global.time_elapsed.connect(_on_time_elapsed)
    
    course_manager.course_completed.connect(_on_course_completed)
    course_manager.course_failed.connect(_on_course_failed)
    
    # Setup player
    player.add_to_group("player")
    camera.position_smoothing_enabled = true
    
    # Start game
    start_game()

func _process(delta: float):
    if not is_paused:
        game_time += delta
        Global.update_time(delta)
        
        # Update camera to follow player
        camera.position.x = player.position.x
        camera.position.y = player.position.y

func start_game():
    Global.reset_score()
    game_time = 0.0
    is_paused = false
    
    # Generate course
    course_manager.generate_course(Global.current_difficulty)
    
    # Position player at start
    player.position = Vector2(100, 200)
    player.velocity = Vector2.ZERO

func _on_score_changed(new_score: int):
    score_label.text = "Score: %d" % new_score

func _on_combo_changed(new_combo: int):
    if new_combo > 1:
        combo_label.text = "Combo x%d" % new_combo
        combo_label.visible = true
    else:
        combo_label.visible = false

func _on_time_elapsed(seconds: float):
    time_label.text = "Time: %.1f" % seconds

func _on_course_completed():
    # Victory!
    get_tree().change_scene_to_file("res://scenes/VictoryScreen.tscn")

func _on_course_failed():
    # Defeat!
    get_tree().change_scene_to_file("res://scenes/DefeatScreen.tscn")

func _input(event):
    if event.is_action_pressed("ui_cancel"):
        toggle_pause()

func toggle_pause():
    is_paused = not is_paused
    get_tree().paused = is_paused
    # Would show pause menu here