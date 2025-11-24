extends Node

signal score_changed(new_score: int)
signal combo_changed(new_combo: int)
signal time_elapsed(seconds: float)

var score: int = 0
var combo: int = 0
var time_elapsed: float = 0.0
var current_difficulty: String = "Normal"
var unlocked_skins: Array[String] = ["robot"]
var current_skin: String = "robot"
var current_trail: String = "rainbow"
var missions_completed: Dictionary = {}
var achievements: Dictionary = {}

func _ready():
    # Initialize unlocked content
    unlocked_skins = ["robot", "ninja"]
    current_skin = "robot"

func add_score(points: int):
    score += points
    combo += 1
    score_changed.emit(score)
    combo_changed.emit(combo)

func reset_score():
    score = 0
    combo = 0
    time_elapsed = 0.0
    score_changed.emit(score)
    combo_changed.emit(combo)

func break_combo():
    combo = 0
    combo_changed.emit(combo)

func update_time(delta: float):
    time_elapsed += delta
    time_elapsed.emit(time_elapsed)

func unlock_skin(skin_name: String):
    if skin_name not in unlocked_skins:
        unlocked_skins.append(skin_name)

func set_skin(skin_name: String):
    if skin_name in unlocked_skins:
        current_skin = skin_name

func complete_mission(mission_id: String):
    missions_completed[mission_id] = true

func unlock_achievement(achievement_id: String):
    achievements[achievement_id] = true