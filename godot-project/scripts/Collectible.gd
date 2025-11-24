extends Area2D
class_name Collectible

signal collected

var value: int = 10
var collected: bool = false

func _ready():
    body_entered.connect(_on_body_entered)

func _on_body_entered(body):
    if body is Player and not collected:
        collected = true
        collected.emit()
        Global.add_score(value)
        on_collect()

func on_collect():
    # Visual and audio feedback
    var tween = create_tween()
    tween.tween_property(self, "scale", Vector2(1.5, 1.5), 0.1)
    tween.tween_property(self, "scale", Vector2.ZERO, 0.2)
    tween.tween_callback(queue_free)