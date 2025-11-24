extends Node
class_name CourseManager

signal course_completed
signal course_failed

var current_course: Node2D
var segment_scenes: Array[PackedScene] = []
var current_difficulty: float = 1.0
var segments_completed: int = 0
var total_segments: int = 8

func _ready():
    load_segment_scenes()

func load_segment_scenes():
    # Load segment scenes (would be preloaded in real implementation)
    # For now, we'll create them dynamically
    pass

func generate_course(difficulty: String):
    current_difficulty = match difficulty:
        "Easy": 0.8
        "Normal": 1.0
        "Hard": 1.3
        "Extreme": 1.6
        _: 1.0
    
    total_segments = match difficulty:
        "Easy": 5
        "Normal": 8
        "Hard": 12
        "Extreme": 15
        _: 8
    
    create_course()

func create_course():
    # Clear existing course
    if current_course:
        current_course.queue_free()
    
    current_course = Node2D.new()
    add_child(current_course)
    
    # Generate random segments
    for i in range(total_segments):
        var segment = create_random_segment(i)
        segment.position.x = i * 800  # Each segment is 800 pixels wide
        current_course.add_child(segment)

func create_random_segment(index: int):
    var segment = Node2D.new()
    segment.name = "Segment_" + str(index)
    
    # Add platform
    var platform = StaticBody2D.new()
    platform.name = "Platform"
    var platform_shape = CollisionShape2D.new()
    platform_shape.shape = RectangleShape2D.new()
    platform_shape.shape.size = Vector2(800, 50)
    platform.position.y = 300
    platform.add_child(platform_shape)
    
    var platform_sprite = Sprite2D.new()
    platform_sprite.texture = create_colored_texture(Color.BROWN, Vector2(800, 50))
    platform_sprite.position = Vector2(0, 300)
    segment.add_child(platform_sprite)
    segment.add_child(platform)
    
    # Add random hazards based on difficulty
    var hazard_count = int(2 * current_difficulty)
    for i in range(hazard_count):
        add_random_hazard(segment, index)
    
    # Add collectibles
    var collectible_count = 3
    for i in range(collectible_count):
        add_collectible(segment, index)
    
    # Add goal at the end
    if index == total_segments - 1:
        add_goal(segment)
    
    return segment

func add_random_hazard(segment: Node2D, segment_index: int):
    var hazard_types = ["spinner", "hammer", "wind"]
    var hazard_type = hazard_types[randi() % hazard_types.size()]
    
    match hazard_type:
        "spinner":
            var spinner = RotatingSpinner.new()
            spinner.position = Vector2(randf_range(100, 700), randf_range(100, 250))
            spinner.set_difficulty_multiplier(current_difficulty)
            spinner.player_hit.connect(_on_hazard_hit)
            segment.add_child(spinner)
        "hammer":
            var hammer = SwingingHammer.new()
            hammer.position = Vector2(randf_range(100, 700), 150)
            hammer.set_difficulty_multiplier(current_difficulty)
            hammer.player_hit.connect(_on_hazard_hit)
            segment.add_child(hammer)
        "wind":
            var wind = WindZone.new()
            wind.position = Vector2(400, 200)
            wind.set_difficulty_multiplier(current_difficulty)
            segment.add_child(wind)

func add_collectible(segment: Node2D, segment_index: int):
    var collectible = Collectible.new()
    collectible.value = 10
    collectible.position = Vector2(randf_range(100, 700), randf_range(50, 250))
    
    var collectible_sprite = Sprite2D.new()
    collectible_sprite.texture = create_colored_texture(Color.GOLD, Vector2(20, 20))
    collectible.add_child(collectible_sprite)
    
    var collectible_shape = CollisionShape2D.new()
    collectible_shape.shape = CircleShape2D.new()
    collectible_shape.shape.radius = 10
    collectible.add_child(collectible_shape)
    
    segment.add_child(collectible)

func add_goal(segment: Node2D):
    var goal = Area2D.new()
    goal.name = "Goal"
    
    var goal_shape = CollisionShape2D.new()
    goal_shape.shape = RectangleShape2D.new()
    goal_shape.shape.size = Vector2(100, 100)
    goal.add_child(goal_shape)
    
    var goal_sprite = Sprite2D.new()
    goal_sprite.texture = create_colored_texture(Color.GREEN, Vector2(100, 100))
    goal.add_child(goal_sprite)
    
    goal.body_entered.connect(_on_goal_reached)
    segment.add_child(goal)

func _on_hazard_hit():
    course_failed.emit()

func _on_goal_reached(body):
    if body is Player:
        course_completed.emit()

func create_colored_texture(color: Color, size: Vector2) -> ImageTexture:
    var image = Image.create(size.x, size.y, false, Image.FORMAT_RGB8)
    image.fill(color)
    var texture = ImageTexture.new()
    texture.set_image(image)
    return texture