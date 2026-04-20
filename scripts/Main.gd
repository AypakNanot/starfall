extends Node2D

var score: int = 0
var star_scene: PackedScene
var bomb_scene: PackedScene
var background_stars: Array[Vector2] = []
var star_sizes: Array[float] = []
var star_phases: Array[float] = []
var star_blink_speeds: Array[float] = []
var is_paused: bool = false
var is_game_over: bool = false
var paused_blink_timer: float = 0.0
var bomb_hits: int = 0
const MAX_BOMB_HITS = 10

const SPAWN_INTERVAL = 0.8
const SPAWN_X_MIN = 80.0
const SPAWN_X_MAX = 880.0
const SPAWN_Y = -30.0
const BOMB_SPAWN_INTERVAL = 10.0
const NUM_STARS = 80
const SCROLL_SPEED = 20.0

func _ready() -> void:
	star_scene = load("res://scenes/Star.tscn")
	bomb_scene = load("res://scenes/Bomb.tscn")
	$SpawnTimer.timeout.connect(_on_spawn_timer_timeout)
	$BombTimer.timeout.connect(_on_bomb_timer_timeout)
	# Keep processing when paused for input and background animation
	process_mode = PROCESS_MODE_ALWAYS
	# Generate background stars with random blink phases
	for i in range(NUM_STARS):
		background_stars.append(Vector2(randf_range(0, 960), randf_range(0, 540)))
		star_sizes.append(randf_range(1, 3))
		star_phases.append(randf_range(0, PI * 2))
		star_blink_speeds.append(randf_range(0.5, 2.0))
	# Spawn initial 1 star
	spawn_new_star()
	# Spawn initial 1 bomb
	spawn_new_bomb()
	# Start bomb timer (every 10 seconds)
	$BombTimer.start()
	queue_redraw()

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and event.keycode == KEY_SPACE:
		toggle_pause()

func toggle_pause() -> void:
	is_paused = !is_paused
	if is_paused:
		$SpawnTimer.stop()
		$BombTimer.stop()
		$Player.process_mode = PROCESS_MODE_DISABLED
		for child in get_children():
			if child.name.begins_with("Star") or child.name.begins_with("Bomb"):
				child.process_mode = PROCESS_MODE_DISABLED
	else:
		if not is_game_over:
			$SpawnTimer.start()
			$BombTimer.start()
		$Player.process_mode = PROCESS_MODE_INHERIT
		for child in get_children():
			if child.name.begins_with("Star") or child.name.begins_with("Bomb"):
				child.process_mode = PROCESS_MODE_INHERIT

func _process(delta: float) -> void:
	# Always update background stars for scrolling and blinking effect
	paused_blink_timer += delta * 2.0
	# Scroll and update background stars
	for i in range(background_stars.size()):
		var star = background_stars[i]
		star.y += SCROLL_SPEED * delta * (star_sizes[i] / 2.0)
		# Update blink phase
		star_phases[i] += star_blink_speeds[i] * delta
		# Respawn when off screen
		if star.y > 540:
			star.y = 0
			star.x = randf_range(0, 960)
			star_phases[i] = randf_range(0, PI * 2)
		background_stars[i] = star
	# Update paused label blinking
	if is_paused:
		var alpha = 0.3 + 0.7 * (sin(paused_blink_timer * PI) * 0.5 + 0.5)
		$CanvasLayer/PausedLabel.modulate.a = alpha
		$CanvasLayer/PausedLabel.visible = true
	else:
		$CanvasLayer/PausedLabel.visible = false
	queue_redraw()

func _draw() -> void:
	# Draw dark blue background
	draw_rect(Rect2(0, 0, 960, 540), Color(0.05, 0.05, 0.15))
	# Draw scrolling blinking background stars
	for i in range(background_stars.size()):
		# Calculate alpha from sine wave for blinking (0.3 to 1.0)
		var alpha = 0.3 + 0.7 * (sin(star_phases[i]) * 0.5 + 0.5)
		draw_circle(background_stars[i], star_sizes[i], Color(0.8, 0.8, 1.0, alpha))

func count_stars() -> int:
	var star_count = 0
	for child in get_children():
		if child.name.begins_with("Star"):
			star_count += 1
	return star_count

func _on_spawn_timer_timeout() -> void:
	# Count current stars on screen
	var star_count = count_stars()
	# Don't spawn if we already have 1 or more
	if star_count >= 1:
		return
	# Spawn new star with speed based on current score
	spawn_new_star()

func spawn_new_star() -> void:
	var star = star_scene.instantiate()
	star.position.x = randf_range(SPAWN_X_MIN, SPAWN_X_MAX)
	star.position.y = SPAWN_Y
	# Calculate fall speed based on score: every 200 points increase speed by 25%, max 2x
	var speed_multiplier = 1.0 + (score / 200.0) * 0.25
	speed_multiplier = min(speed_multiplier, 2.0)
	star.fall_speed = star.BASE_FALL_SPEED * speed_multiplier
	star.caught.connect(_on_star_caught)
	star.missed.connect(_on_star_missed)
	add_child(star)

func _on_star_caught(points: int) -> void:
	score += points
	$Player.on_caught()
	print("+10")
	_update_score_display()
	ensure_min_stars()

func _on_star_missed(points: int) -> void:
	score = max(0, score + points)
	$Player.on_missed()
	print("-1")
	_update_score_display()
	ensure_min_stars()

func _on_bomb_timer_timeout() -> void:
	if is_game_over || is_paused:
		return
	spawn_new_bomb()

func spawn_new_bomb() -> void:
	var bomb = bomb_scene.instantiate()
	bomb.name = "Bomb"
	bomb.position.x = randf_range(SPAWN_X_MIN, SPAWN_X_MAX)
	bomb.position.y = SPAWN_Y
	bomb.hit.connect(_on_bomb_hit)
	add_child(bomb)

func _on_bomb_hit() -> void:
	bomb_hits += 1
	$Player.half_width()
	print("Bomb hit! bomb_hits: ", bomb_hits)
	if bomb_hits >= MAX_BOMB_HITS:
		game_over()

func game_over() -> void:
	is_game_over = true
	$SpawnTimer.stop()
	$BombTimer.stop()
	$Player.process_mode = PROCESS_MODE_DISABLED
	$CanvasLayer/GameOverLabel.visible = true

func ensure_min_stars() -> void:
	var star_count = count_stars()
	while star_count < 1 and not is_game_over:
		spawn_new_star()
		star_count += 1

func _update_score_display() -> void:
	$CanvasLayer/ScoreLabel.text = str(score)
