extends Hazard
class_name SwingingHammer

@onready var hammer: Sprite2D = $Hammer
@onready var collision_shape: CollisionShape2D = $CollisionShape2D

var swing_angle: float = 90.0
var swing_speed: float = 2.0
var time: float = 0.0

func _ready():
    super._ready()
    damage = 1

func _physics_process(delta: float):
    time += delta * swing_speed * speed_multiplier
    var angle = sin(time) * swing_angle
    hammer.rotation_degrees = angle
    collision_shape.rotation_degrees = angle

func set_difficulty_multiplier(multiplier: float):
    super.set_difficulty_multiplier(multiplier)
    swing_speed = 2.0 * multiplier