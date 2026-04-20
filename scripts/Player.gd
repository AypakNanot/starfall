extends CharacterBody2D

const SPEED = 1000.0
const MARGIN = 20.0
const INITIAL_WIDTH = 60.0
const HEIGHT = 15.0
const MIN_WIDTH = 60.0
const MAX_WIDTH = 260.0
const WIDTH_CHANGE_CAUGHT = 10.0
const WIDTH_CHANGE_MISSED = 20.0

var current_width: float

func _ready() -> void:
	current_width = INITIAL_WIDTH
	_update_shape()
	queue_redraw()

func _draw() -> void:
	draw_rect(Rect2(-current_width/2, -HEIGHT/2, current_width, HEIGHT), Color(0.2, 0.7, 0.9))

func _process(delta: float) -> void:
	# Don't move when game is paused
	if get_parent().is_paused:
		velocity.x = 0
		move_and_slide()
		return

	var direction = Input.get_axis("ui_left", "ui_right")
	velocity.x = direction * SPEED

	var viewport_rect = get_viewport_rect()
	position.x = clamp(position.x, MARGIN + current_width/2, viewport_rect.size.x - MARGIN - current_width/2)

	move_and_slide()

func on_caught() -> void:
	current_width = min(current_width + WIDTH_CHANGE_CAUGHT, MAX_WIDTH)
	_update_shape()
	queue_redraw()

func on_missed() -> void:
	current_width = max(current_width - WIDTH_CHANGE_MISSED, MIN_WIDTH)
	_update_shape()
	queue_redraw()

func half_width() -> void:
	current_width = max(current_width / 2.0, MIN_WIDTH)
	_update_shape()
	queue_redraw()

func _update_shape() -> void:
	$CollisionShape2D.shape = RectangleShape2D.new()
	$CollisionShape2D.shape.size = Vector2(current_width, HEIGHT)
