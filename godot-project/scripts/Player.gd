extends CharacterBody2D
class_name Player

const SPEED: float = 300.0
const JUMP_VELOCITY: float = -500.0
const DASH_SPEED: float = 600.0
const DASH_DURATION: float = 0.2

var gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")
var is_dashing: bool = false
var dash_time: float = 0.0
var can_dash: bool = true
var trail_particles: CPUParticles2D

@onready var sprite: Sprite2D = $Sprite2D
@onready var collision_shape: CollisionShape2D = $CollisionShape2D
@onready var dash_cooldown: Timer = $DashCooldown
@onready var trail_effect: CPUParticles2D = $TrailEffect

func _ready():
    # Setup trail effect
    trail_effect.emitting = false
    dash_cooldown.timeout.connect(_on_dash_cooldown_finished)
    update_skin(Global.current_skin)

func _physics_process(delta: float):
    # Add gravity
    if not is_on_floor():
        velocity.y += gravity * delta
    
    # Handle dash
    if is_dashing:
        dash_time -= delta
        if dash_time <= 0:
            is_dashing = false
            velocity.x = move_toward(velocity.x, 0, SPEED)
            trail_effect.emitting = false
        else:
            velocity.x = DASH_SPEED * sign(velocity.x)
    
    # Handle jump
    if Input.is_action_just_pressed("ui_accept") and is_on_floor() and not is_dashing:
        velocity.y = JUMP_VELOCITY
    
    # Handle movement
    if not is_dashing:
        var direction := Input.get_axis("ui_left", "ui_right")
        if direction:
            velocity.x = direction * SPEED
            # Flip sprite based on direction
            sprite.flip_h = direction < 0
        else:
            velocity.x = move_toward(velocity.x, 0, SPEED)
        
        # Handle dash
        if Input.is_action_just_pressed("dash") and can_dash:
            start_dash()
    
    move_and_slide()

func start_dash():
    is_dashing = true
    dash_time = DASH_DURATION
    can_dash = false
    dash_cooldown.start()
    trail_effect.emitting = true
    
    # Add dash effect
    var tween = create_tween()
    tween.tween_property(sprite, "modulate", Color.WHITE, 0.1)
    tween.tween_property(sprite, "modulate", Color(1, 1, 1, 0.5), 0.1)

func _on_dash_cooldown_finished():
    can_dash = true

func update_skin(skin_name: String):
    # Update sprite based on skin
    match skin_name:
        "robot":
            sprite.modulate = Color.SILVER
        "ninja":
            sprite.modulate = Color.DARK_GRAY
        "alien":
            sprite.modulate = Color.GREEN
        "knight":
            sprite.modulate = Color.STEEL_BLUE
        "cartoon_animal":
            sprite.modulate = Color.ORANGE
        _:
            sprite.modulate = Color.WHITE

func take_damage():
    # Flash red when hit
    var tween = create_tween()
    tween.tween_property(sprite, "modulate", Color.RED, 0.1)
    tween.tween_property(sprite, "modulate", Color.WHITE, 0.1)
    Global.break_combo()