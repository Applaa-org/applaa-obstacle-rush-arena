extends StaticBody2D
class_name CollapsingPlatform

@onready var sprite: Sprite2D = $Sprite2D
@onready var collision_shape: CollisionShape2D = $CollisionShape2D
@onready var timer: Timer = $Timer

var is_collapsing: bool = false
var collapse_delay: float = 1.0

func _ready():
    timer.wait_time = collapse_delay
    timer.timeout.connect(_on_collapse_complete)

func _on_body_entered(body):
    if body is Player and not is_collapsing:
        start_collapse()

func start_collapse():
    is_collapsing = true
    timer.start()
    
    # Visual feedback
    var tween = create_tween()
    tween.tween_property(sprite, "modulate", Color.RED, 0.3)
    tween.tween_property(sprite, "modulate", Color.TRANSPARENT, collapse_delay)

func _on_collapse_complete():
    queue_free()

func set_difficulty_multiplier(multiplier: float):
    collapse_delay = max(0.3, 1.0 / multiplier)
    timer.wait_time = collapse_delay