---
title: Catch Falling Objects Game Design
change-id: create-catch-falling-objects-game
---

# Design: Catch Falling Objects Game

## Architecture

### Node Hierarchy

```
Main.tscn (Node2D)
├── Player (CharacterBody2D)
│   ├── Sprite2D
│   └── CollisionShape2D
├── SpawnTimer (Timer)
└── CanvasLayer
    └── ScoreLabel (Label)
```

```
Player.tscn (CharacterBody2D)
├── Sprite2D
└── CollisionShape2D
```

```
Star.tscn (Area2D)
├── Sprite2D
└── CollisionShape2D
```

### Signal Flow

```
SpawnTimer.timeout → Main._on_spawn_timer_timeout() → Star instantiated
Star.caught → Main._on_star_caught() → score += 10
Star.missed → Main._on_star_missed() → score -= 1
Star.body_entered → Star._on_body_entered() → collision detection
```

## Implementation Strategy

### Player Movement

- Use `Input.get_axis("ui_left", "ui_right")` for input
- Multiply by speed (400 px/s) and `delta` for frame-independent movement
- Clamp position to screen bounds with 20px margin
- Use `move_and_slide()` for collision handling

### Star Spawning

- Timer triggers every 0.8 seconds
- Random X position: `randf_range(80, 880)`
- Fixed Y position: -30 (above visible area)
- Instantiate from PackedScene

### Collision Detection

- Star uses Area2D with `body_entered` signal
- Check if colliding body is Player
- Emit `caught` signal on collision
- Track position for bottom detection

### Score Management

- Stored in Main.gd as `score` variable
- Minimum value: 0 (clamped when subtracting)
- Updated via signals from Star instances
- Displayed in CanvasLayer Label

## Technical Decisions

### Why CharacterBody2D for Player?

CharacterBody2D is designed for kinematic characters controlled by code:
- Built-in `move_and_slide()` for smooth collision response
- No physics forces needed (direct movement control)
- More predictable than RigidBody2D for keyboard input

### Why Area2D for Stars?

Area2D is lightweight for detection-only nodes:
- Doesn't participate in physics simulation
- `body_entered` signal is ideal for trigger-based detection
- Lower overhead than CollisionObject2D

### Why Direct Position Updates for Stars?

- Predictable fall speed is more important than physics accuracy
- Easier to control exact gameplay balance
- No need for collision response (stars don't bounce)

## Constants

```gdscript
# Player
SPEED = 400
MARGIN = 20

# Star
FALL_SPEED = 300
SCREEN_HEIGHT = 540

# Main
SPAWN_INTERVAL = 0.8
SPAWN_X_MIN = 80
SPAWN_X_MAX = 880
SPAWN_Y = -30
POINTS_CAUGHT = 10
POINTS_MISSED = 1
```

## Future Considerations

- Add randomized fall speeds for variety (200-400 range)
- Add visual/audio feedback on catch
- Add difficulty progression (increase spawn rate over time)
- Add high score persistence
- Add pause/menu system
