---
title: Implementation Tasks
change-id: create-catch-falling-objects-game
---

# Implementation Tasks

## Phase 1: Project Setup

1. **Initialize Godot project** ✅
   - Create new Godot project in current directory
   - Configure project settings:
     - Display mode: Windowed
     - Window size: 960x540
     - Renderer: Compatibility

2. **Create directory structure** ✅
   - Create `scenes/` directory
   - Create `scripts/` directory
   - Create `assets/textures/` directory

## Phase 2: Player Scene

3. **Create Player.tscn scene** ✅
   - Create root node: CharacterBody2D named "Player"
   - Add Sprite2D child node
   - Add CollisionShape2D child node with CircleShape2D (radius 28)
   - Configure Sprite2D:
     - Create blue circle texture
     - Set size to 60x60 pixels

4. **Implement Player.gd script** ✅
   - Create script `scripts/Player.gd`
   - Define constants:
     - `SPEED = 400`
     - `MARGIN = 20`
   - Implement `_process(delta)` method:
     - Get axis input from ui_left/ui_right
     - Apply movement with speed * delta
     - Clamp position to screen bounds (MARGIN to viewport_width - MARGIN)
     - Call `move_and_slide()`

## Phase 3: Star Scene

5. **Create Star.tscn scene** ✅
   - Create root node: Area2D named "Star"
   - Add Sprite2D child node
   - Add CollisionShape2D child node with CircleShape2D (radius 12)
   - Configure Sprite2D:
     - Create yellow star texture
     - Set size to 24x24 pixels

6. **Implement Star.gd script** ✅
   - Create script `scripts/Star.gd`
   - Define constants:
     - `FALL_SPEED = 300`
     - `SCREEN_HEIGHT = 540`
   - Define signals:
     - `caught(points: int)`
     - `missed(points: int)`
   - Connect `body_entered` signal to `_on_body_entered()`
   - Implement `_process(delta)` method:
     - Move position.y down by FALL_SPEED * delta
     - Check if position.y > SCREEN_HEIGHT
     - If off-screen bottom: emit missed(-1) and queue_free()
   - Implement `_on_body_entered(body)` method:
     - Check if body is Player
     - If player: emit caught(10) and queue_free()

## Phase 4: Main Scene

7. **Create Main.tscn scene** ✅
   - Create root node: Node2D named "Main"
   - Add script `scripts/Main.gd` to root
   - Add Player instance as child
   - Add Timer child node named "SpawnTimer"
   - Add CanvasLayer child node
   - Add Label child to CanvasLayer named "ScoreLabel"
   - Configure ScoreLabel:
     - Position: (20, 20)
     - Text: "0"
     - Font size: 32
     - Modulate: white

8. **Implement Main.gd script** ✅
   - Create script `scripts/Main.gd`
   - Define signals:
     - `star_caught(points: int)`
     - `star_missed(points: int)`
   - Define variables:
     - `score = 0`
     - `star_scene = preload("res://scenes/Star.tscn")`
   - Define constants:
     - `SPAWN_INTERVAL = 0.8`
     - `SPAWN_X_MIN = 80`
     - `SPAWN_X_MAX = 880`
     - `SPAWN_Y = -30`
   - Implement `_ready()`:
     - Configure SpawnTimer.wait_time = SPAWN_INTERVAL
     - Connect SpawnTimer.timeout to `_on_spawn_timer_timeout()`
     - Start SpawnTimer
   - Implement `_on_spawn_timer_timeout()`:
     - Create Star instance from star_scene
     - Set random X position (SPAWN_X_MIN to SPAWN_X_MAX)
     - Set Y position to SPAWN_Y
     - Connect Star.caught to `_on_star_caught()`
     - Connect Star.missed to `_on_star_missed()`
     - Add Star as child
   - Implement `_on_star_caught(points)`:
     - Add points to score
     - Print "+10" to console
     - Update ScoreLabel text
   - Implement `_on_star_missed(points)`:
     - Subtract points from score (clamp to 0)
     - Print "-1" to console
     - Update ScoreLabel text

## Phase 5: Project Configuration

9. **Configure Auto Load** ✅
   - Set Main.tscn as Main Scene in project settings

10. **Set Background** ✅
    - Add ColorRect or background sprite to Main.tscn
    - Set background to dark blue color

## Phase 6: Validation

11. **Test player movement** ⏭️
    - Launch game in Godot editor
    - Verify left arrow moves player left
    - Verify right arrow moves player right
    - Verify boundary constraints work

12. **Test star spawning** ⏭️
    - Launch game
    - Verify stars spawn every 0.8 seconds
    - Verify stars appear at random X positions
    - Verify stars fall at correct speed

13. **Test collision and scoring** ⏭️
    - Launch game
    - Catch 3 stars and verify +30 score
    - Miss 2 stars and verify -2 score
    - Verify score never goes negative
    - Verify score updates in UI

14. **Run acceptance criteria** ⏭️
    - Verify all 6 acceptance criteria from spec
    - Ensure game runs indefinitely without crashes

---

**Implementation Status:** Code generation complete. Testing tasks (11-14) require running the game in Godot Editor.
