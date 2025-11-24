extends Hazard
class_name RotatingSpinner

@onready var sprite: Sprite2D = $Sprite2D
@onready var collision_shape: CollisionShape2D = $CollisionShape2D

var rotation_speed: float = 100.0

func _ready():
    super._ready()
    damage = 1

func _physics_process(delta: float):
    rotation_degrees += rotation_speed * speed_multiplier * delta

func set_difficulty_multiplier(multiplier: float):
    super.set_difficulty_multiplier(multiplier)
    rotation_speed = 100.0 * multiplier