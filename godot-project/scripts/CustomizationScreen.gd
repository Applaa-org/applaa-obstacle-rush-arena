extends Control

@onready var title_label: Label = $VBoxContainer/TitleLabel
@onready var skin_grid: GridContainer = $VBoxContainer/SkinGrid
@onready var back_button: Button = $VBoxContainer/BackButton

var skin_buttons: Dictionary = {}

func _ready():
    back_button.pressed.connect(_on_back_pressed)
    create_skin_buttons()

func create_skin_buttons():
    var skins = ["robot", "ninja", "alien", "knight", "cartoon_animal"]
    var colors = [Color.SILVER, Color.DARK_GRAY, Color.GREEN, Color.STEEL_BLUE, Color.ORANGE]
    
    for i in range(skins.size()):
        var skin_name = skins[i]
        var skin_color = colors[i]
        
        var button = Button.new()
        button.text = skin_name.capitalize()
        button.custom_minimum_size = Vector2(150, 50)
        
        # Style button
        var style_box = StyleBoxFlat.new()
        style_box.bg_color = skin_color
        style_box.corner_radius_top_left = 5
        style_box.corner_radius_top_right = 5
        style_box.corner_radius_bottom_left = 5
        style_box.corner_radius_bottom_right = 5
        button.add_theme_stylebox_override("normal", style_box)
        
        # Check if unlocked
        if skin_name in Global.unlocked_skins:
            button.pressed.connect(_on_skin_selected.bind(skin_name))
        else:
            button.disabled = true
            button.text += " (Locked)"
        
        skin_grid.add_child(button)
        skin_buttons[skin_name] = button

func _on_skin_selected(skin_name: String):
    Global.set_skin(skin_name)
    # Visual feedback
    for button in skin_grid.get_children():
        button.modulate = Color.WHITE
    skin_buttons[skin_name].modulate = Color.YELLOW

func _on_back_pressed():
    get_tree().change_scene_to_file("res://scenes/StartScreen.tscn")