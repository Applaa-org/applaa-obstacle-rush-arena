extends Control

@onready var title_label: Label = $VBoxContainer/TitleLabel
@onready var missions_list: VBoxContainer = $VBoxContainer/ScrollContainer/MissionsList
@onready var back_button: Button = $VBoxContainer/BackButton

func _ready():
    back_button.pressed.connect(_on_back_pressed)
    populate_missions()

func populate_missions():
    missions_list.get_children().clear()
    
    var missions = [
        {"id": "dodge_traps", "description": "Dodge 50 traps", "target": 50},
        {"id": "complete_courses", "description": "Complete 3 courses", "target": 3},
        {"id": "survive_time", "description": "Survive 90 seconds", "target": 90}
    ]
    
    for mission in missions:
        var mission_label = Label.new()
        mission_label.text = "%s (%d/%d)" % [mission.description, 0, mission.target]  # Would track progress
        mission_label.add_theme_font_size_override("font_size", 18)
        missions_list.add_child(mission_label)

func _on_back_pressed():
    get_tree().change_scene_to_file("res://scenes/StartScreen.tscn")