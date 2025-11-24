extends Area2D
class_name Hazard

signal player_hit

var damage: int = 1
var speed_multiplier: float = 1.0

func _ready():
    body_entered.connect(_on_body_entered)

func _on_body_entered(body):
    if body is Player:
        player_hit.emit()
        body.take_damage()
        handle_player_collision(body)

func handle_player_collision(player: Player):
    # Override in subclasses
    pass

func set_difficulty_multiplier(multiplier: float):
    speed_multiplier = multiplier