extends Area2D
class_name WindZone

@onready var particles: CPUParticles2D = $Particles
@onready var arrow: Sprite2D = $Arrow

var wind_force: float = 200.0
var wind_direction: Vector2 = Vector2.RIGHT

func _ready():
    body_entered.connect(_on_body_entered)
    body_exited.connect(_on_body_exited)
    particles.emitting = true

func _on_body_entered(body):
    if body is Player:
        set_physics_process(true)

func _on_body_exited(body):
    if body is Player:
        set_physics_process(false)

func _physics_process(delta: float):
    var player = get_tree().get_first_node_in_group("player")
    if player and player in get_overlapping_bodies():
        player.velocity += wind_direction * wind_force * speed_multiplier * delta

func set_difficulty_multiplier(multiplier: float):
    wind_force = 200.0 * multiplier