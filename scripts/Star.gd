extends Area2D

signal caught(points: int)
signal missed(points: int)

const BASE_FALL_SPEED = 300.0
const SCREEN_HEIGHT = 540.0
const SIZE = 24.0
const ROTATION_SPEED = 12.0
const CAUGHT_ANIM_SPEED = 8.0

var fall_speed: float
var is_caught: bool = false
var anim_timer: float = 0.0

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	rotation = randf_range(0, 360)

func _process(delta: float) -> void:
	# Don't move when game is paused
	if get_parent().is_paused:
		return

	if is_caught:
		anim_timer += delta
		scale = Vector2.ONE * (1.0 + anim_timer * 2.0)
		modulate.a = 1.0 - anim_timer * CAUGHT_ANIM_SPEED
		if modulate.a <= 0:
			queue_free()
		return

	position.y += fall_speed * delta
	rotation += ROTATION_SPEED * delta

	if get_global_position().y > SCREEN_HEIGHT - SIZE:
		missed.emit(-1)
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player" and not is_caught:
		is_caught = true
		caught.emit(10)
		# Disable collision after catch
		set_deferred("monitoring", false)
