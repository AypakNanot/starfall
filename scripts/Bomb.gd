extends Area2D

signal hit()

const BASE_FALL_SPEED = 600.0  # double star speed
const SCREEN_HEIGHT = 540.0
const SIZE = 32.0
const ROTATION_SPEED = 45.0

var fall_speed: float = BASE_FALL_SPEED

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	rotation = randf_range(0, 360)

func _process(delta: float) -> void:
	# Don't move when game is paused
	if get_parent().is_paused:
		return

	position.y += fall_speed * delta
	rotation += ROTATION_SPEED * delta

	if get_global_position().y > SCREEN_HEIGHT - SIZE:
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		hit.emit()
		# Explosion pop animation
		scale = Vector2.ONE
		modulate.a = 1.0
		set_deferred("monitoring", false)
		queue_free()
